require "test_helper"

class Kamal::RollbackCandidateLoaderTest < ActiveSupport::TestCase
  test "parses rollback candidates from version output" do
    output = <<~TEXT
      VERSION        IMAGE                         DEPLOYED AT           CURRENT
      a1b2c3d        registry/app:a1b2c3d          2026-06-28 10:00      yes
      9f8e7d6        registry/app:9f8e7d6          2026-06-27 22:00      no
    TEXT

    candidates = Kamal::RollbackCandidateLoader.parse(output)

    assert_equal 2, candidates.length
    assert candidates.first.current
    assert_equal "9f8e7d6", candidates.second.version
    assert_equal "registry/app:9f8e7d6", candidates.second.image
  end
end
