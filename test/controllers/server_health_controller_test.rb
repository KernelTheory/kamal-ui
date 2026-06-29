require "test_helper"

class ServerHealthControllerTest < ActionDispatch::IntegrationTest
  test "shows server health screen and refresh action" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)

    get project_server_health_path(project), headers: basic_auth_headers

    assert_response :success
    assert_select "h2", text: "Server Health"
    assert_select "form[action=?]", refresh_project_server_health_path(project)
  end

  test "refresh enqueues sampling job" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)

    assert_enqueued_with(job: SampleServerHealthJob) do
      post refresh_project_server_health_path(project), headers: basic_auth_headers
    end

    assert_redirected_to project_server_health_path(project)
  end

  private

  def basic_auth_headers
    { "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("kamal", "kamal-ui") }
  end
end
