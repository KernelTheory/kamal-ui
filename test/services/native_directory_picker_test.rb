require "test_helper"
require "tmpdir"

class NativeDirectoryPickerTest < ActiveSupport::TestCase
  test "returns selected macos directory path" do
    Dir.mktmpdir do |dir|
      picker = NativeDirectoryPicker.new

      with_host_os("darwin") do
        with_capture2e([ "#{dir}\n", mock_status(true) ]) do
          assert_equal dir, picker.pick
        end
      end
    end
  end

  test "returns nil when picker is canceled" do
    picker = NativeDirectoryPicker.new

    with_host_os("darwin") do
      with_capture2e([ "cancelled", mock_status(false) ]) do
        assert_nil picker.pick
      end
    end
  end

  private

  def mock_status(success)
    Object.new.tap do |status|
      status.define_singleton_method(:success?) { success }
    end
  end

  def with_capture2e(response)
    original = Open3.method(:capture2e)
    Open3.define_singleton_method(:capture2e) { |*| response }

    yield
  ensure
    Open3.define_singleton_method(:capture2e, original)
  end

  def with_host_os(host_os)
    original = RbConfig::CONFIG["host_os"]
    RbConfig::CONFIG["host_os"] = host_os

    yield
  ensure
    RbConfig::CONFIG["host_os"] = original
  end
end
