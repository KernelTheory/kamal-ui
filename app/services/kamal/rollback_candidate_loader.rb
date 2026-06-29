require "open3"

module Kamal
  class RollbackCandidateLoader
    Candidate = Data.define(:version, :image, :deployed_at, :current, :metadata)

    def initialize(project, metadata_loader: GitMetadataLoader.new(project))
      @project = project
      @metadata_loader = metadata_loader
    end

    def candidates
      output, status = Open3.capture2e(*command, chdir: @project.path)
      return [] unless status.success?

      self.class.parse(output).map do |candidate|
        candidate.with(metadata: @metadata_loader.metadata_for(candidate.version))
      end
    end

    def command
      [ "bundle", "exec", "kamal", "app", "images" ]
    end

    def self.parse(output)
      output.each_line.filter_map do |line|
        parse_line(line)
      end
    end

    def self.parse_line(line)
      return if line.match?(/\AVERSION\s+/i)

      parts = line.strip.split(/\s{2,}/)
      if parts.length < 2
        image = line.strip.split.find { |part| part.include?(":") }
        return unless image

        version = image.split(":").last
        return if version.blank?

        return Candidate.new(version, image, nil, false, nil)
      end

      current = parts.any? { |part| part.match?(/\A(yes|current|\*)\z/i) }
      Candidate.new(parts[0], parts[1], parts[2], current, nil)
    end
  end
end
