require "open3"

module Kamal
  class PrerequisiteChecker
    MINIMUM_KAMAL_VERSION = Gem::Version.new("2.12.0")
    Check = Data.define(:name, :ok, :message)
    Result = Data.define(:checks) do
      def ok?
        checks.all?(&:ok)
      end
    end

    def initialize(project)
      @project = project
    end

    def check
      Result.new(checks: [
        kamal_version_check,
        docker_check,
        secrets_check
      ])
    end

    private

    def kamal_version_check
      output, status = Open3.capture2e(*%w[bundle exec kamal version], chdir: @project.path)
      return Check.new(name: "Kamal", ok: false, message: "Kamal is not available in the target app") unless status.success?

      version = output[/\d+\.\d+\.\d+/]
      ok = version && Gem::Version.new(version) >= MINIMUM_KAMAL_VERSION
      message = ok ? "Kamal #{version}" : "Kamal 2.12.0 or newer is required"

      Check.new(name: "Kamal", ok: ok, message: message)
    end

    def docker_check
      _output, status = Open3.capture2e(*%w[docker info])
      Check.new(
        name: "Docker",
        ok: status.success?,
        message: status.success? ? "Docker is running" : "Docker is missing or not running"
      )
    end

    def secrets_check
      path = File.join(@project.path, ".kamal", "secrets")
      Check.new(
        name: "Secrets",
        ok: File.exist?(path),
        message: File.exist?(path) ? ".kamal/secrets exists" : ".kamal/secrets is missing"
      )
    end
  end
end
