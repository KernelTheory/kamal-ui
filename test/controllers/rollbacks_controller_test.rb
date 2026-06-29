require "test_helper"

class RollbacksControllerTest < ActionDispatch::IntegrationTest
  test "shows rollback candidates" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)

    get project_rollbacks_path(project), headers: basic_auth_headers

    assert_response :success
    assert_select "h2", text: "Rollback"
  end

  test "creates rollback command only after confirmation" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)

    assert_enqueued_with(job: RunKamalCommandJob) do
      post project_rollbacks_path(project),
        params: { rollback: { version: "a1b2c3d", confirmation: "Demo" } },
        headers: basic_auth_headers
    end

    run = project.command_runs.last
    assert_equal "rollback", run.action_name
    assert_equal [ "bundle", "exec", "kamal", "rollback", "a1b2c3d" ], run.command
  end

  test "rejects rollback without matching confirmation" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)

    assert_no_difference -> { project.command_runs.count } do
      post project_rollbacks_path(project),
        params: { rollback: { version: "a1b2c3d", confirmation: "wrong" } },
        headers: basic_auth_headers
    end
  end

  private

  def basic_auth_headers
    { "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("kamal", "kamal-ui") }
  end
end
