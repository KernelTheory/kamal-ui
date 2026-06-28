require "test_helper"

class Kamal::LogFileTest < ActiveSupport::TestCase
  test "writes command output to command run log path" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)
    run = project.command_runs.create!(action_name: "deploy", command: [ "echo", "ok" ])

    log = Kamal::LogFile.new(run)
    log.append("hello\n")

    assert_equal "hello\n", File.read(log.path)
  ensure
    FileUtils.rm_f(log.path) if defined?(log) && log
  end
end
