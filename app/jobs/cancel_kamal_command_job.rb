class CancelKamalCommandJob < ApplicationJob
  queue_as :default

  def perform(command_run)
    Kamal::CommandRunner.cancel(command_run)
  end
end
