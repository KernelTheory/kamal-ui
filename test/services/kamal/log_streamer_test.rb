require "test_helper"

class Kamal::LogStreamerTest < ActiveSupport::TestCase
  test "parses timestamp and level from kamal log lines" do
    line = "2026-06-28T10:15:30Z app[web-1]: ERROR payment failed"

    entry = Kamal::LogStreamer.parse_line(line)

    assert_equal Time.iso8601("2026-06-28T10:15:30Z"), entry.timestamp
    assert_equal "error", entry.level
    assert_equal "app[web-1]", entry.source
    assert_equal "payment failed", entry.message
  end

  test "detects level without timestamp" do
    entry = Kamal::LogStreamer.parse_line("worker: warn retries exhausted")

    assert_nil entry.timestamp
    assert_equal "warn", entry.level
    assert_equal "worker", entry.source
    assert_equal "retries exhausted", entry.message
  end

  test "filters entries by level and query" do
    entries = [
      Kamal::LogStreamer.parse_line("web: INFO booted"),
      Kamal::LogStreamer.parse_line("web: ERROR database timeout")
    ]

    filtered = Kamal::LogStreamer.filter(entries, level: "error", query: "database")

    assert_equal [ "database timeout" ], filtered.map(&:message)
  end

  test "redacts secrets from downloadable log output" do
    output = Kamal::LogStreamer.redact("Authorization: Bearer abc123\npassword=my-secret\napi_key: shh\n")

    assert_includes output, "Authorization: [REDACTED]"
    assert_includes output, "password=[REDACTED]"
    assert_includes output, "api_key: [REDACTED]"
    refute_includes output, "abc123"
    refute_includes output, "my-secret"
    refute_includes output, "shh"
  end
end
