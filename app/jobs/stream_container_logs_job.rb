class StreamContainerLogsJob < ApplicationJob
  queue_as :default

  def perform(project, source: nil, query: nil, level: nil, lines: 200)
    Kamal::LogStreamer.new(project).capture(source: source, query: query, level: level, lines: lines).each do |entry|
      Turbo::StreamsChannel.broadcast_append_to(
        [ project, :logs ],
        target: "project_logs_#{project.id}",
        partial: "logs/entry",
        locals: { entry: entry }
      )
    end
  end
end
