require "yaml"

module Kamal
  class ConfigLoader
    Config = Data.define(:path, :config_path, :service_name, :name)

    def initialize(path)
      @path = File.expand_path(path.to_s)
    end

    def load
      raise ArgumentError, "Project path does not exist" unless Dir.exist?(@path)

      config_path = find_config_path
      data = YAML.safe_load_file(config_path, aliases: true) || {}
      service_name = data["service"].presence || File.basename(@path)

      Config.new(path: @path, config_path: config_path, service_name: service_name, name: service_name)
    end

    private

    def find_config_path
      candidates = [
        File.join(@path, "config", "deploy.yml"),
        File.join(@path, "deploy.yml")
      ]

      candidates.find { |candidate| File.file?(candidate) } || raise(ArgumentError, "No deploy.yml found")
    end
  end
end
