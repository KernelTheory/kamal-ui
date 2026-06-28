module Kamal
  class LogFile
    def initialize(command_run)
      @command_run = command_run
    end

    def path
      @path ||= begin
        dir = Rails.root.join("log", "command_runs", Rails.env, @command_run.project_id.to_s)
        FileUtils.mkdir_p(dir)
        dir.join("#{@command_run.id}.log").to_s
      end
    end

    def append(line)
      rotate_if_needed
      File.open(path, "a") { |file| file.write(line) }
    end

    private

    def rotate_if_needed
      return unless File.exist?(path)
      return if File.size(path) < @command_run.project.log_max_size_bytes

      FileUtils.mv(path, "#{path}.1", force: true)
    end
  end
end
