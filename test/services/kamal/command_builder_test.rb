require "test_helper"

class Kamal::CommandBuilderTest < ActiveSupport::TestCase
  test "builds deploy command as an array" do
    project = Project.new(path: Rails.root.to_s)

    assert_equal [ "bundle", "exec", "kamal", "deploy" ], Kamal::CommandBuilder.new(project).build("deploy")
  end

  test "rejects unknown actions" do
    project = Project.new(path: Rails.root.to_s)

    assert_raises(ArgumentError) { Kamal::CommandBuilder.new(project).build("destroy") }
  end
end
