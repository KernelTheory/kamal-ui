require "open3"

module Kamal
  class ServerHealthSampler
    class_attribute :cache_store, default: nil

    Sample = Data.define(:server, :cpu_percent, :memory_percent, :disk_percent, :load_average, :uptime, :sampled_at) do
      def tone
        return "danger" if [ cpu_percent, memory_percent, disk_percent ].any? { |value| value.to_f >= 90 }
        return "warn" if [ cpu_percent, memory_percent, disk_percent ].any? { |value| value.to_f >= 75 }

        "ok"
      end
    end

    HEALTH_SCRIPT = "printf '%s cpu=%s memory=%s disk=%s load=%s uptime=%s\\n' \"$(hostname)\" \"$(top -bn1 | awk '/Cpu/ {print 100-$8; exit}')\" \"$(free | awk '/Mem:/ {printf \\\"%.1f\\\", $3/$2*100}')\" \"$(df -P / | awk 'NR==2 {gsub(/%/,\\\"\\\",$5); print $5}')\" \"$(awk '{print $1}' /proc/loadavg)\" \"$(uptime -p)\"".freeze

    def initialize(project)
      @project = project
    end

    def sample
      output, status = Open3.capture2e(*command, chdir: @project.path)
      return [] unless status.success?

      self.class.parse(output)
    end

    def command
      [ "bundle", "exec", "kamal", "server", "exec", HEALTH_SCRIPT ]
    end

    def self.parse(output, sampled_at: Time.current)
      output.each_line.filter_map do |line|
        parse_line(line, sampled_at: sampled_at)
      end
    end

    def self.parse_line(line, sampled_at:)
      match = line.strip.match(/\A(?<server>\S+)\s+cpu=(?<cpu>[\d.]+)\s+memory=(?<memory>[\d.]+)\s+disk=(?<disk>[\d.]+)\s+load=(?<load>[\d.]+)\s+uptime=(?<uptime>.+)\z/)
      return unless match

      Sample.new(
        match[:server],
        match[:cpu].to_f,
        match[:memory].to_f,
        match[:disk].to_f,
        match[:load].to_f,
        match[:uptime],
        sampled_at
      )
    end

    def self.write_history(project, samples, limit: 60)
      history = (history(project) + samples).last(limit)
      cache.write(cache_key(project), history)
      history
    end

    def self.history(project)
      cache.read(cache_key(project)) || []
    end

    def self.cache_key(project)
      "projects/#{project.id}/server-health"
    end

    def self.cache
      cache_store || Rails.cache
    end
  end
end
