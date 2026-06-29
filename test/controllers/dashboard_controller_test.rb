require "test_helper"

class DashboardControllerTest < ActionDispatch::IntegrationTest
  test "does not render hygiene security checks" do
    get root_path, headers: basic_auth_headers

    assert_response :success
    assert_select ".hygiene-security-checks", count: 0
  end

  private

  def basic_auth_headers
    { "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("kamal", "kamal-ui") }
  end
end
