require "test_helper"

class Kamal::CommandLogReaderTest < ActiveSupport::TestCase
  test "returns only the requested number of preview lines" do
    run = command_run_with_log("one\ntwo\nthree\n")

    assert_equal "two\nthree\n", Kamal::CommandLogReader.new(run).preview(lines: 2)
  ensure
    FileUtils.rm_f(run&.output_log_path)
  end

  test "returns the full log content" do
    run = command_run_with_log("first\nmiddle\nlast\n")

    assert_equal "first\nmiddle\nlast\n", Kamal::CommandLogReader.new(run).full
  ensure
    FileUtils.rm_f(run&.output_log_path)
  end

  private

  def command_run_with_log(content)
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)
    run = project.command_runs.create!(action_name: "deploy", command: [ "bundle", "exec", "kamal", "deploy" ])
    path = Rails.root.join("tmp", "command-log-reader-test-#{Process.pid}-#{run.id}.log")
    File.write(path, content)
    run.update!(output_log_path: path.to_s)
    run
  end
end
