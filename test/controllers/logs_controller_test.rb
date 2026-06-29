require "test_helper"

class LogsControllerTest < ActionDispatch::IntegrationTest
  test "shows project logs screen" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)

    get project_logs_path(project), headers: basic_auth_headers

    assert_response :success
    assert_select "h2", text: "Logs"
    assert_select "form[action=?]", project_logs_path(project)
    assert_select ".observability-form"
    assert_select "input[data-log-autoscroll]"
    assert_select "pre.observability-log.log-output-full"
    assert_select "form[action=?]", download_project_logs_path(project)
  end

  test "downloads redacted visible buffer" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)

    post download_project_logs_path(project),
      params: { logs: { buffer: "password=secret\nok\n" } },
      headers: basic_auth_headers

    assert_response :success
    assert_equal "text/plain", response.media_type
    assert_includes response.body, "password=[REDACTED]"
    refute_includes response.body, "secret"
  end

  private

  def basic_auth_headers
    { "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("kamal", "kamal-ui") }
  end
end
