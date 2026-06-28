module CommandsHelper
  def command_log_preview(run)
    Kamal::CommandLogReader.new(run).preview(lines: 2)
  end
end
