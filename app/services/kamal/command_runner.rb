require "open3"

module Kamal
  class CommandRunner
    def initialize(command_run)
      @command_run = command_run
      @project = command_run.project
      @log_file = LogFile.new(command_run)
    end

    def run
      mark_running

      Open3.popen2e(*@command_run.command, chdir: @project.path, pgroup: true) do |_stdin, output, wait_thread|
        @command_run.update!(pid: wait_thread.pid, output_log_path: @log_file.path)

        output.each do |line|
          @log_file.append(line)
          broadcast(line)
        end

        complete(wait_thread.value.exitstatus)
      end
    rescue Errno::ENOENT => error
      @log_file.append("#{error.message}\n")
      @command_run.update!(status: "failed", completed_at: Time.current, exit_status: 127, output_log_path: @log_file.path)
      self.class.broadcast_activity(@command_run)
    end

    def self.cancel(command_run)
      return false unless command_run.pid

      Process.kill("TERM", -command_run.pid)
      command_run.update!(status: "canceled", completed_at: Time.current)
      broadcast_activity(command_run)
      true
    rescue Errno::ESRCH
      command_run.update!(status: "canceled", completed_at: Time.current)
      broadcast_activity(command_run)
      false
    end

    def self.broadcast_activity(command_run)
      broadcast_project_activity(command_run)
      broadcast_command_status(command_run)
    end

    def self.broadcast_project_activity(command_run)
      Turbo::StreamsChannel.broadcast_replace_to(
        command_run.project,
        target: "command_run_#{command_run.id}",
        partial: "commands/activity_item",
        locals: { run: command_run.reload }
      )
    rescue StandardError
      nil
    end

    def self.broadcast_command_status(command_run)
      Turbo::StreamsChannel.broadcast_replace_to(
        command_run,
        target: "command_run_status_#{command_run.id}",
        partial: "commands/status",
        locals: { run: command_run.reload }
      )
    rescue StandardError
      nil
    end

    private

    def mark_running
      @command_run.update!(status: "running", started_at: Time.current)
      self.class.broadcast_activity(@command_run)
    end

    def complete(exit_status)
      return if @command_run.reload.status == "canceled"

      @command_run.update!(
        status: exit_status.zero? ? "succeeded" : "failed",
        completed_at: Time.current,
        exit_status: exit_status
      )
      self.class.broadcast_activity(@command_run)
    end

    def broadcast(line)
      Turbo::StreamsChannel.broadcast_append_to(
        @command_run,
        target: "command_output_#{@command_run.id}",
        partial: "commands/output_line",
        locals: { line: line }
      )
    rescue StandardError
      nil
    end
  end
end
