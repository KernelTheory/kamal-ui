module CommandsHelper
  def command_log_preview(run)
    Kamal::CommandLogReader.new(run).preview(lines: 2)
  end

  def activity_timestamp(run)
    run.created_at.in_time_zone.strftime("%b %-d, %-l:%M %p").strip
  end

  def activity_duration(run)
    return unless run.elapsed_seconds

    "#{run.elapsed_seconds}s"
  end
end
