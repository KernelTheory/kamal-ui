require "test_helper"

class AuthenticationTest < ActionDispatch::IntegrationTest
  test "requires basic auth" do
    get root_path

    assert_response :unauthorized
  end

  test "allows valid basic auth" do
    get root_path, headers: basic_auth_headers

    assert_response :success
  end

  private

  def basic_auth_headers
    { "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("kamal", "kamal-ui") }
  end
end
