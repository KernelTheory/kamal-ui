require "test_helper"

class CommandsControllerTest < ActionDispatch::IntegrationTest
  test "creates command run with generated command and browser metadata" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)

    assert_enqueued_with(job: RunKamalCommandJob) do
      post project_commands_path(project),
        params: { command: { action_name: "deploy" } },
        headers: basic_auth_headers
    end

    run = project.command_runs.last
    assert_redirected_to project_path(project)
    assert_equal [ "bundle", "exec", "kamal", "deploy" ], run.command
    assert_equal "127.0.0.1", run.browser_ip
  end

  test "blocks concurrent command per project" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)
    project.command_runs.create!(action_name: "deploy", status: "running", command: [ "bundle", "exec", "kamal", "deploy" ])

    assert_no_difference -> { project.command_runs.count } do
      post project_commands_path(project),
        params: { command: { action_name: "redeploy" } },
        headers: basic_auth_headers
    end
  end

  test "shows the complete log for one command run" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)
    run = project.command_runs.create!(action_name: "deploy", command: [ "bundle", "exec", "kamal", "deploy" ])
    path = Rails.root.join("tmp", "commands-controller-test-#{run.id}.log")
    File.write(path, "first\nmiddle\nlast\n")
    run.update!(output_log_path: path.to_s)

    get project_command_path(project, run), headers: basic_auth_headers

    assert_response :success
    assert_select ".log-output-full", text: "first\nmiddle\nlast\n"
    assert_select "a.back-to-project-link[href=?]", project_path(project) do
      assert_select ".button-label", text: "Back to project"
    end
  ensure
    FileUtils.rm_f(path) if defined?(path)
  end

  test "shows command log inside project shell with live update targets" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)
    run = project.command_runs.create!(action_name: "deploy", status: "running", command: [ "bundle", "exec", "kamal", "deploy" ])

    get project_command_path(project, run), headers: basic_auth_headers

    assert_response :success
    assert_select "main.app-shell"
    assert_select ".project-list a.active", text: "Demo"
    assert_select "turbo-cable-stream-source"
    assert_select "#command_run_status_#{run.id}"
    assert_select "pre#command_output_#{run.id}.log-output-full"
  end

  test "redirects legacy command log URL to nested project command URL" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)
    run = project.command_runs.create!(action_name: "deploy", command: [ "bundle", "exec", "kamal", "deploy" ])

    get command_path(run), headers: basic_auth_headers

    assert_redirected_to project_command_path(project, run)
  end

  private

  def basic_auth_headers
    { "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("kamal", "kamal-ui") }
  end
end
