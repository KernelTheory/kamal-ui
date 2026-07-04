require "test_helper"

class DashboardControllerTest < ActionDispatch::IntegrationTest
  test "does not render hygiene security checks" do
    get root_path

    assert_response :success
    assert_select ".hygiene-security-checks", count: 0
  end

end
