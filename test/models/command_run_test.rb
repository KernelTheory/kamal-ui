require "test_helper"

class CommandRunTest < ActiveSupport::TestCase
  test "renders generated command from array" do
    run = CommandRun.new(command: [ "bundle", "exec", "kamal", "deploy" ])

    assert_equal "bundle exec kamal deploy", run.generated_command
  end

  test "labels running command as in progress" do
    run = CommandRun.new(status: "running")

    assert_equal "In progress", run.status_label
    assert_equal "in-progress", run.status_tone
  end

  test "labels terminal command statuses" do
    assert_equal "succeeded", CommandRun.new(status: "succeeded").status_tone
    assert_equal "failed", CommandRun.new(status: "failed").status_tone
  end
end
