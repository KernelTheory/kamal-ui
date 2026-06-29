require "open3"

module Kamal
  class GitMetadataLoader
    Metadata = Data.define(:version, :commit, :author, :subject)

    def initialize(project)
      @project = project
    end

    def metadata_for(version)
      output, status = Open3.capture2e("git", "show", "-s", "--format=%h%x09%an%x09%s", version.to_s, chdir: @project.path)
      return fallback(version) unless status.success?

      commit, author, subject = output.strip.split("\t", 3)
      Metadata.new(version, commit.presence, author.presence, subject.presence)
    rescue SystemCallError
      fallback(version)
    end

    private

    def fallback(version)
      Metadata.new(version, nil, nil, nil)
    end
  end
end
