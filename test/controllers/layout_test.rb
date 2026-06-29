require "test_helper"

class LayoutTest < ActionDispatch::IntegrationTest
  test "renders global theme toggle" do
    get root_path, headers: basic_auth_headers

    assert_response :success
    assert_select ".app-theme-toggle"
    assert_select ".theme-icon-light svg"
    assert_select ".theme-icon-dark svg"
  end

  test "renders global kamal docs link" do
    get root_path, headers: basic_auth_headers

    assert_response :success
    assert_select ".app-header a[href='https://kamal-deploy.org/']", text: "Kamal docs"
  end

  test "does not render duplicate sidebar brand" do
    get root_path, headers: basic_auth_headers

    assert_response :success
    assert_select ".sidebar h1", count: 0
  end

  test "renders compact design shell landmarks" do
    get root_path, headers: basic_auth_headers

    assert_response :success
    assert_select "header.app-header"
    assert_select "main.app-shell"
    assert_select "aside.sidebar"
    assert_select ".content"
  end

  private

  def basic_auth_headers
    { "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("kamal", "kamal-ui") }
  end
end
