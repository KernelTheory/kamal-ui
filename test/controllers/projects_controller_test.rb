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

  test "shows collapsed activity previews and load more CTA" do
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
    assert_select ".log-output-preview", text: /line two 0.*line three 0/m
    assert_select ".log-output-preview", text: /line one 0/, count: 0
    assert_select "a", text: "Load older activities"
  ensure
    Dir.glob(Rails.root.join("tmp", "projects-controller-test-*.log")).each { |path| FileUtils.rm_f(path) }
  end

  private

  def basic_auth_headers
    { "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("kamal", "kamal-ui") }
  end
end
