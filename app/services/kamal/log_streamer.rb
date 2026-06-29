require "open3"
require "time"

module Kamal
  class LogStreamer
    Entry = Data.define(:timestamp, :level, :source, :message) do
      def formatted
        [ timestamp&.iso8601, source, level.upcase, message ].compact.join(" ")
      end
    end

    LEVEL_PATTERN = /\b(debug|info|warn|warning|error|fatal)\b/i
    SECRET_PATTERNS = [
      [ /(authorization:\s*)(bearer\s+)?[^\s]+/i, "\\1[REDACTED]" ],
      [ /((?:password|api[_-]?key|secret|token)\s*[:=]\s*)[^\s]+/i, "\\1[REDACTED]" ]
    ].freeze

    def initialize(project)
      @project = project
    end

    def capture(source: nil, query: nil, level: nil, lines: 200)
      output, status = Open3.capture2e(*command(lines: lines, container_id: container_id(source)), chdir: @project.path)
      return [] unless status.success?

      self.class.filter(parse(output), source: source, query: query, level: level)
    end

    def stream(source: nil, query: nil, level: nil, lines: 200, follow: true)
      Open3.popen2e(*command(lines: lines, follow: follow, container_id: container_id(source)), chdir: @project.path, pgroup: true) do |_stdin, output, wait_thread|
        output.each do |line|
          entry = self.class.parse_line(line)
          next unless self.class.matches?(entry, source: source, query: query, level: level)

          yield entry
        end

        wait_thread.value
      end
    end

    def parse(output)
      output.each_line.map { |line| self.class.parse_line(line) }
    end

    def command(lines:, follow: false, container_id: nil)
      safe_lines = lines.to_i.clamp(1, 2_000)
      command = [ "bundle", "exec", "kamal", "app", "logs", "--lines", safe_lines.to_s ]
      command += [ "--container-id", container_id ] if container_id.present?
      command << "--follow" if follow
      command
    end

    def self.parse_line(line)
      raw = line.to_s.strip
      timestamp = nil
      rest = raw

      if (match = raw.match(/\A(?<timestamp>\d{4}-\d{2}-\d{2}T\S+)\s+(?<rest>.*)\z/))
        timestamp = Time.iso8601(match[:timestamp])
        rest = match[:rest]
      end

      source = nil
      message = rest
      if (match = rest.match(/\A(?<source>[^:]+):\s*(?<message>.*)\z/))
        source = match[:source]
        message = match[:message]
      end

      level = detect_level(message)
      message = message.sub(/\A#{Regexp.escape(level)}(?:ing)?\b[:\s-]*/i, "") if level != "info"

      Entry.new(timestamp, level, source, message)
    rescue ArgumentError
      Entry.new(nil, detect_level(line), nil, raw)
    end

    def self.detect_level(text)
      match = text.to_s.match(LEVEL_PATTERN)
      level = match ? match[1].downcase : "info"
      level == "warning" ? "warn" : level
    end

    def self.filter(entries, source: nil, query: nil, level: nil)
      entries.select { |entry| matches?(entry, source: source, query: query, level: level) }
    end

    def self.matches?(entry, source: nil, query: nil, level: nil)
      source_match = source.blank? || source == "all" || entry.source.to_s.include?(source.to_s)
      level_match = level.blank? || level == "all" || entry.level == level
      query_match = query.blank? || entry.formatted.downcase.include?(query.to_s.downcase)

      source_match && level_match && query_match
    end

    def self.redact(output)
      SECRET_PATTERNS.reduce(output.to_s) do |text, (pattern, replacement)|
        text.gsub(pattern, replacement)
      end
    end

    private

    def container_id(source)
      source.to_s.match?(/\A[0-9a-f]{6,64}\z/i) ? source.to_s : nil
    end
  end
end
