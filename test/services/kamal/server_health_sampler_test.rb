require "test_helper"

class Kamal::ServerHealthSamplerTest < ActiveSupport::TestCase
  test "parses health sample rows" do
    output = <<~TEXT
      web-1 cpu=17.4 memory=62.1 disk=44.0 load=0.43 uptime=12 days
      job-1 cpu=91.0 memory=82.0 disk=77.5 load=4.10 uptime=3 hours
    TEXT

    samples = Kamal::ServerHealthSampler.parse(output, sampled_at: Time.zone.local(2026, 6, 28, 10))

    assert_equal 2, samples.length
    assert_equal "web-1", samples.first.server
    assert_equal 17.4, samples.first.cpu_percent
    assert_equal 62.1, samples.first.memory_percent
    assert_equal 44.0, samples.first.disk_percent
    assert_equal 0.43, samples.first.load_average
    assert_equal "12 days", samples.first.uptime
    assert_equal "danger", samples.second.tone
  end

  test "stores rolling history in rails cache" do
    project = Project.create!(name: "Demo", path: Rails.root.to_s, config_path: Rails.root.join("config/deploy.yml").to_s)
    samples = [ Kamal::ServerHealthSampler::Sample.new("web-1", 10.0, 20.0, 30.0, 0.1, "1 day", Time.current) ]
    store = ActiveSupport::Cache::MemoryStore.new

    Kamal::ServerHealthSampler.cache_store = store
    Kamal::ServerHealthSampler.write_history(project, samples, limit: 1)

    assert_equal samples, Kamal::ServerHealthSampler.history(project)
  ensure
    Kamal::ServerHealthSampler.cache_store = nil
  end
end
