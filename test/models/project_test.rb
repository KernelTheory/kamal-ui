require "test_helper"

class ProjectTest < ActiveSupport::TestCase
  test "normalizes local paths" do
    project = Project.new(name: "App", path: ".", config_path: "config/deploy.yml")

    project.valid?

    assert_equal Rails.root.to_s, project.path
    assert_equal Rails.root.join("config/deploy.yml").to_s, project.config_path
  end
end
