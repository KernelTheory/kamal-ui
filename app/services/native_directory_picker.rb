require "open3"
require "rbconfig"

class NativeDirectoryPicker
  def self.pick
    new.pick
  end

  def pick
    return macos_pick if macos?

    nil
  end

  private

  def macos?
    RbConfig::CONFIG.fetch("host_os").include?("darwin")
  end

  def macos_pick
    output, status = Open3.capture2e(
      "osascript",
      "-e",
      'POSIX path of (choose folder with prompt "Choose Kamal app directory")'
    )

    return unless status.success?

    path = output.strip
    File.directory?(path) ? path : nil
  end
end
