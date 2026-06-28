require "test_helper"
require "tmpdir"

class Kamal::PrerequisiteCheckerTest < ActiveSupport::TestCase
  test "returns failed checks when kamal docker or secrets are missing" do
    Dir.mktmpdir do |dir|
      project = Project.new(path: dir)

      with_capture2e([ "not found", mock_status(false) ]) do
        result = Kamal::PrerequisiteChecker.new(project).check

        assert_not result.ok?
        assert_equal [ "Kamal", "Docker", "Secrets" ], result.checks.map(&:name)
      end
    end
  end

  test "accepts kamal 2 12 and existing secrets" do
    Dir.mktmpdir do |dir|
      FileUtils.mkdir_p(File.join(dir, ".kamal"))
      File.write(File.join(dir, ".kamal", "secrets"), "")
      project = Project.new(path: dir)
      responses = [
        [ "Kamal 2.12.0", mock_status(true) ],
        [ "Docker OK", mock_status(true) ]
      ]

      with_capture2e(->(*) { responses.shift }) do
        result = Kamal::PrerequisiteChecker.new(project).check

        assert result.ok?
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
    Open3.define_singleton_method(:capture2e) do |*args, **kwargs|
      response.respond_to?(:call) ? response.call(*args, **kwargs) : response
    end

    yield
  ensure
    Open3.define_singleton_method(:capture2e, original)
  end
end
