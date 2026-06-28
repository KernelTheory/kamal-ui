require "test_helper"

class DirectoryPickerControllerTest < ActionDispatch::IntegrationTest
  test "redirects with selected path" do
    with_native_pick(Rails.root.to_s) do
      post directory_picker_path, headers: basic_auth_headers
    end

    assert_redirected_to root_path(selected_path: Rails.root.to_s)
  end

  test "redirects with alert when canceled" do
    with_native_pick(nil) do
      post directory_picker_path, headers: basic_auth_headers
    end

    assert_redirected_to root_path
    assert_equal "No directory selected.", flash[:alert]
  end

  private

  def basic_auth_headers
    { "HTTP_AUTHORIZATION" => ActionController::HttpAuthentication::Basic.encode_credentials("kamal", "kamal-ui") }
  end

  def with_native_pick(value)
    original = NativeDirectoryPicker.method(:pick)
    NativeDirectoryPicker.define_singleton_method(:pick) { value }

    yield
  ensure
    NativeDirectoryPicker.define_singleton_method(:pick, original)
  end
end
