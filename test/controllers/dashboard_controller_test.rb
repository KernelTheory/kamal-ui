require "test_helper"

class DashboardControllerTest < ActionDispatch::IntegrationTest
  test "renders hygiene security checks from markdown document" do
    get root_path, headers: basic_auth_headers

    assert_response :success
    assert_select ".hygiene-security-checks h2", text: "Hygiene security checks"
    assert_select ".hygiene-security-checks li", text: /Patch the OS/
  end

  private

  def basic_auth_headers
    { "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("kamal", "kamal-ui") }
  end
end
