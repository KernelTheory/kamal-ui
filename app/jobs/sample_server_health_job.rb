class SampleServerHealthJob < ApplicationJob
  queue_as :default

  def perform(project)
    samples = Kamal::ServerHealthSampler.new(project).sample
    Kamal::ServerHealthSampler.write_history(project, samples)
  end
end
