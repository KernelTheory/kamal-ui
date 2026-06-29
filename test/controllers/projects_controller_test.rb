require "test_helper"
require "tmpdir"

class ProjectsControllerTest < ActionDispatch::IntegrationTest
  test "loads a local Kamal project" do
    Dir.mktmpdir do |dir|
      FileUtils.mkdir_p(File.join(dir, "config"))
      File.write(File.join(dir, "config", "deploy.yml"), "service: demo\n")

      post projects_path,
        params: { project: { path: dir, log_max_size_mb: 2 } },
        headers: basic_auth_headers

      project = Project.find_by!(path: dir)
      assert_redirected_to project_path(project)
      assert_equal "demo", project.name
      assert_equal 2.megabytes, project.log_max_size_bytes
    end
  end

  test "shows native directory picker" do
    get root_path, params: { selected_path: Rails.root.to_s }, headers: basic_auth_headers

    assert_response :success
    assert_select ".native-picker"
    assert_select ".selected-path", text: Rails.root.to_s
    assert_select "input[type=hidden][name='project[path]'][value=?]", Rails.root.to_s
  end

  test "ignores unpermitted identity fields" do
    Dir.mktmpdir do |dir|
      FileUtils.mkdir_p(File.join(dir, "config"))
      File.write(File.join(dir, "config", "deploy.yml"), "service: demo\n")

      assert_no_difference -> { Project.column_names.include?("admin") ? Project.where(admin: true).count : 0 } do
        post projects_path,
          params: { project: { path: dir, admin: true, role: "owner" } },
          headers: basic_auth_headers
      end
    end
  end

  test "shows compact activity rows and load more CTA" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)
    7.times do |index|
      run = project.command_runs.create!(
        action_name: "deploy",
        command: [ "bundle", "exec", "kamal", "deploy" ],
        created_at: index.minutes.ago
      )
      path = Rails.root.join("tmp", "projects-controller-test-#{run.id}.log")
      File.write(path, "line one #{index}\nline two #{index}\nline three #{index}\n")
      run.update!(output_log_path: path.to_s)
    end

    get project_path(project), headers: basic_auth_headers

    assert_response :success
    assert_select ".activity-item", count: 5
    assert_select ".log-output-preview", count: 0
    assert_select ".activity-command-row", count: 5
    assert_select ".activity-command", text: "bundle exec kamal deploy"
    assert_select "a.activity-log-link.button-small[href=?]", project_command_path(project, project.command_runs.newest_first.first) do
      assert_select ".button-label", text: "Review full log"
    end
    assert_select "a", text: "Load older activities"
  ensure
    Dir.glob(Rails.root.join("tmp", "projects-controller-test-*.log")).each { |path| FileUtils.rm_f(path) }
  end

  test "shows labeled activity metadata with timestamp" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)
    run = project.command_runs.create!(
      action_name: "deploy",
      status: "succeeded",
      command: [ "bundle", "exec", "kamal", "deploy" ],
      browser_ip: "127.0.0.1",
      created_at: Time.zone.local(2026, 6, 28, 15, 21),
      started_at: Time.zone.local(2026, 6, 28, 15, 21),
      completed_at: Time.zone.local(2026, 6, 28, 15, 21, 37)
    )

    get project_path(project), headers: basic_auth_headers

    assert_response :success
    assert_select "#command_run_#{run.id} .activity-summary", text: /Deploy\s+Succeeded\s+Jun 28, 3:21 PM\s+Duration\s+37s\s+Port\s+127\.0\.0\.1/
    assert_select "#command_run_#{run.id} .activity-meta-item", text: /Port\s+127\.0\.0\.1/
    assert_select "#command_run_#{run.id} .activity-meta-item", text: /Duration\s+37s/
    assert_select "#command_run_#{run.id} time", text: "Jun 28, 3:21 PM"
    assert_select "#command_run_#{run.id} a.activity-log-link[href=?]", project_command_path(project, run)
  end

  test "disables action CTAs while command is active" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)
    project.command_runs.create!(action_name: "deploy", status: "running", command: [ "bundle", "exec", "kamal", "deploy" ])

    get project_path(project), headers: basic_auth_headers

    assert_response :success
    assert_select ".container-status-button[aria-disabled=true]"
    assert_select "a.container-status-button[href]", count: 0
    assert_select ".command-form input[type=submit][disabled]", count: CommandRun::PRIMARY_ACTIONS.size
  end

  test "renders deploy dashboard with design component classes and working command forms" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)

    get project_path(project), headers: basic_auth_headers

    assert_response :success
    assert_select ".page-header"
    assert_select ".deploy-actions .command-form", count: CommandRun::PRIMARY_ACTIONS.size
    assert_select ".command-form input[name='command[action_name]']", count: CommandRun::PRIMARY_ACTIONS.size
    assert_select ".observability-panel a[href=?]", project_logs_path(project), text: "Logs"
    assert_select ".containers-panel table th", text: "Location", count: 1
    assert_select ".containers-panel .table-scroll > table.containers-table", count: 1
    assert_select ".activity-list"
  end

  private

  def basic_auth_headers
    { "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("kamal", "kamal-ui") }
  end
end
