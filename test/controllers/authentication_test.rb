require "test_helper"

class AuthenticationTest < ActionDispatch::IntegrationTest
  test "allows access without authentication" do
    get root_path

    assert_response :success
    assert_nil response.headers["WWW-Authenticate"]
  end
end
