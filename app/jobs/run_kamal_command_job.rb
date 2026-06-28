class RunKamalCommandJob < ApplicationJob
  queue_as :default

  def perform(command_run)
    Kamal::CommandRunner.new(command_run).run
  end
end
