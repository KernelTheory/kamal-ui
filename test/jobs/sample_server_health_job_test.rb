require "test_helper"

class SampleServerHealthJobTest < ActiveJob::TestCase
  test "stores sampled health history" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)
    samples = [ Kamal::ServerHealthSampler::Sample.new("web-1", 10.0, 20.0, 30.0, 0.1, "1 day", Time.current) ]
    sampler = FakeSampler.new(samples)
    store = ActiveSupport::Cache::MemoryStore.new

    Kamal::ServerHealthSampler.cache_store = store
    replace_sampler_new(sampler) do
      SampleServerHealthJob.perform_now(project)

      assert_equal samples, Kamal::ServerHealthSampler.history(project)
    end
    assert sampler.called
  ensure
    Kamal::ServerHealthSampler.cache_store = nil
  end

  FakeSampler = Struct.new(:samples, :called) do
    def sample
      self.called = true
      samples
    end
  end

  def replace_sampler_new(sampler)
    original_new = Kamal::ServerHealthSampler.method(:new)
    Kamal::ServerHealthSampler.define_singleton_method(:new) { |_project| sampler }
    yield
  ensure
    Kamal::ServerHealthSampler.define_singleton_method(:new, original_new)
  end
end
