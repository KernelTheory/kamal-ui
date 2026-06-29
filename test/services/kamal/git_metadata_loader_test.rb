require "test_helper"

class Kamal::GitMetadataLoaderTest < ActiveSupport::TestCase
  test "returns empty metadata when git lookup fails" do
    loader = Kamal::GitMetadataLoader.new(Project.new(path: "/missing/path"))

    metadata = loader.metadata_for("missing")

    assert_equal "missing", metadata.version
    assert_nil metadata.commit
    assert_nil metadata.author
    assert_nil metadata.subject
  end
end
