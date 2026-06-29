require "test_helper"

class StreamContainerLogsJobTest < ActiveJob::TestCase
  test "streams parsed log lines through turbo" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)
    entry = Kamal::LogStreamer.parse_line("web: INFO booted")
    streamer = FakeStreamer.new([ entry ])

    replace_streamer_new(streamer) do
      StreamContainerLogsJob.perform_now(project, source: "web", query: "booted", level: "info", lines: 10)
    end

    assert_equal({ source: "web", query: "booted", level: "info", lines: 10 }, streamer.filters)
  end

  FakeStreamer = Struct.new(:entries, :filters) do
    def capture(**filters)
      self.filters = filters
      entries
    end
  end

  def replace_streamer_new(streamer)
    original_new = Kamal::LogStreamer.method(:new)
    Kamal::LogStreamer.define_singleton_method(:new) { |_project| streamer }
    yield
  ensure
    Kamal::LogStreamer.define_singleton_method(:new, original_new)
  end
end
