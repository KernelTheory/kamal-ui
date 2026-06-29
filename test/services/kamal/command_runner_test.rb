require "test_helper"

class Kamal::CommandRunnerTest < ActiveSupport::TestCase
  test "broadcasts activity replacement and command status update" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)
    run = project.command_runs.create!(action_name: "deploy", command: [ "bundle", "exec", "kamal", "deploy" ])
    calls = []
    channel_class = class << Turbo::StreamsChannel; self; end
    original_broadcast = Turbo::StreamsChannel.method(:broadcast_replace_to)

    channel_class.define_method(:broadcast_replace_to) { |*args, **kwargs| calls << [ args, kwargs ] }
    Kamal::CommandRunner.broadcast_activity(run)

    assert_equal project, calls.first.first.first
    assert_equal "command_run_#{run.id}", calls.first.second[:target]
    assert_equal run, calls.second.first.first
    assert_equal "command_run_status_#{run.id}", calls.second.second[:target]
  ensure
    channel_class&.define_method(:broadcast_replace_to) { |*args, **kwargs| original_broadcast.call(*args, **kwargs) }
  end
end
