require "test_helper"

class ApplicationHelperTest < ActionView::TestCase
  test "renders a small markdown document" do
    html = render_markdown_document("# Title\n\n- First item\n- Second item")

    assert_includes html, "<h2>Title</h2>"
    assert_includes html, "<li>First item</li>"
    assert_includes html, "<li>Second item</li>"
  end

  test "escapes markdown content" do
    html = render_markdown_document("# <script>alert('x')</script>")

    assert_includes html, "&lt;script&gt;"
    assert_not_includes html, "<script>"
  end
end
