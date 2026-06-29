require "test_helper"

class DesignSystemTest < ActiveSupport::TestCase
  test "stylesheet exposes design tokens for both themes" do
    css = Rails.root.join("app/assets/stylesheets/application.css").read

    assert_includes css, "--bg-base:"
    assert_includes css, "--bg-surface:"
    assert_includes css, "--text-primary:"
    assert_includes css, "--accent-glow:"
    assert_includes css, ':root[data-theme="dark"]'
  end

  test "stylesheet defines accessible focus states" do
    css = Rails.root.join("app/assets/stylesheets/application.css").read

    assert_includes css, ":focus-visible"
    assert_includes css, "outline: 2px solid var(--accent)"
  end

  test "stylesheet contains wide tables inside the content column" do
    css = Rails.root.join("app/assets/stylesheets/application.css").read

    assert_match /\.content\s*\{[^}]*overflow-x: hidden/m, css
    assert_match /\.table-scroll\s*\{[^}]*overflow-x: auto/m, css
    assert_match /\.containers-table\s*\{[^}]*min-width:/m, css
  end
end
