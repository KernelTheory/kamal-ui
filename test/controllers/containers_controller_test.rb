require "test_helper"

class ContainersControllerTest < ActionDispatch::IntegrationTest
  test "manual refresh renders project dashboard" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)

    get project_containers_path(project), headers: basic_auth_headers

    assert_response :success
    assert_select "h3", "Containers"
  end

  private

  def basic_auth_headers
    { "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("kamal", "kamal-ui") }
  end
end
