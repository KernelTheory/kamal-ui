require "open3"

module Kamal
  class ContainerInspector
    Container = Data.define(:location, :container_id, :image, :command, :created, :status, :ports, :name) do
      def location_label
        location == "local" ? "Local" : "Remote"
      end
    end

    def initialize(project)
      @project = project
    end

    def containers
      output, status = Open3.capture2e(*%w[bundle exec kamal details], chdir: @project.path)
      return [] unless status.success?

      parse(output)
    end

    def parse(output)
      output.each_line.filter_map do |line|
        parts = line.split(/\s{2,}/).map(&:strip)
        next unless docker_container_row?(parts)

        Container.new(
          location: local_container?(parts) ? "local" : "remote",
          container_id: parts[0],
          image: parts[1],
          command: parts[2],
          created: parts[3],
          status: parts[4],
          ports: parts.length >= 7 ? parts[5] : "",
          name: parts.length >= 7 ? parts[6] : parts[5].to_s
        )
      end
    end

    private

    def docker_container_row?(parts)
      parts.length >= 5 && parts.first.match?(/\A[0-9a-f]{6,}\z/i)
    end

    def local_container?(parts)
      [ parts[5], parts[6] ].compact.any? { |value| value.include?("127.0.0.1") || value.include?("localhost") }
    end
  end
end
