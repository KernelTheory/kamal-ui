module Kamal
  class CommandLogReader
    def initialize(command_run)
      @command_run = command_run
    end

    def preview(lines: 2)
      return "" unless readable?
      return "" unless lines.positive?

      buffer = +""
      File.open(path, "rb") do |file|
        position = file.size
        while position.positive? && buffer.count("\n") <= lines
          read_size = [ 4.kilobytes, position ].min
          position -= read_size
          file.seek(position)
          buffer = file.read(read_size) + buffer
        end
      end

      buffer.lines.last(lines).join
    end

    def full
      return "" unless readable?

      File.read(path)
    end

    private

    def readable?
      path.present? && File.file?(path)
    end

    def path
      @command_run.output_log_path
    end
  end
end
