require "test_helper"

class Kamal::ContainerInspectorTest < ActiveSupport::TestCase
  test "parses docker ps table output and ignores headers" do
    output = <<~TEXT
      CONTAINER ID   IMAGE                 COMMAND                  CREATED       STATUS      PORTS                 NAMES
      b18ee5d52941   localhost:5555/app   "/rails/bin/docker-e..."  6 minutes ago  Up 6 minutes  80/tcp                app_c8-web
      CONTAINER ID   IMAGE                 COMMAND                  CREATED       STATUS
      0f4487264f9b   basecamp/proxy:v1     "kamal-proxy run"        4 weeks ago   Up 7 hours                        kamal-proxy
    TEXT

    containers = Kamal::ContainerInspector.new(Project.new).parse(output)

    assert_equal 2, containers.length
    assert_equal "b18ee5d52941", containers.first.container_id
    assert_equal "localhost:5555/app", containers.first.image
    assert_equal "Up 6 minutes", containers.first.status
    assert_equal "80/tcp", containers.first.ports
    assert_equal "app_c8-web", containers.first.name
    assert_equal "Remote", containers.first.location_label
  end

  test "treats remote loopback port bindings as remote containers" do
    output = <<~TEXT
      CONTAINER ID   IMAGE         COMMAND                  CREATED       STATUS              PORTS                     NAMES
      e28451fb293b   postgres:15   "docker-entrypoint.s..."  2 months ago  Up 8 hours (healthy)  127.0.0.1:5432->5432/tcp  app_c8-db
    TEXT

    container = Kamal::ContainerInspector.new(Project.new).parse(output).first

    assert_equal "postgres:15", container.image
    assert_equal "Remote", container.location_label
  end
end
