require "test_helper"
require "tmpdir"

class Kamal::ConfigLoaderTest < ActiveSupport::TestCase
  test "loads service name from config deploy yml" do
    Dir.mktmpdir do |dir|
      FileUtils.mkdir_p(File.join(dir, "config"))
      File.write(File.join(dir, "config", "deploy.yml"), "service: demo\n")

      config = Kamal::ConfigLoader.new(dir).load

      assert_equal "demo", config.service_name
      assert_equal File.join(dir, "config", "deploy.yml"), config.config_path
    end
  end

  test "rejects directories without deploy config" do
    Dir.mktmpdir do |dir|
      error = assert_raises(ArgumentError) { Kamal::ConfigLoader.new(dir).load }

      assert_equal "No deploy.yml found", error.message
    end
  end
end
