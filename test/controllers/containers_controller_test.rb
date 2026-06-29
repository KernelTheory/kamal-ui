require "test_helper"

class ContainersControllerTest < ActionDispatch::IntegrationTest
  test "manual refresh renders project dashboard" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)

    get project_containers_path(project), headers: basic_auth_headers

    assert_response :success
    assert_select "h3", "Containers"
  end

  test "project dashboard renders container status CTA with refresh icon and loading state" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)

    get project_path(project), headers: basic_auth_headers

    assert_response :success
    assert_select ".containers-panel .panel-header h3", text: "Containers"
    assert_select ".containers-panel .panel-header a.container-status-button[href=?]", project_containers_path(project) do
      assert_select ".button-label", text: "Container status"
      assert_select "svg.refresh-icon"
      assert_select ".button-loading", text: /Checking status/
    end
  end

  test "container status CTA is disabled while command is active" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)
    project.command_runs.create!(action_name: "deploy", status: "queued", command: [ "bundle", "exec", "kamal", "deploy" ])

    get project_path(project), headers: basic_auth_headers

    assert_response :success
    assert_select ".container-status-button[aria-disabled=true]", text: /Container status/
    assert_select "a.container-status-button[href=?]", project_containers_path(project), count: 0
  end

  private

  def basic_auth_headers
    { "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("kamal", "kamal-ui") }
  end
end
