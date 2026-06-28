module Kamal
  class CommandBuilder
    ACTIONS = {
      "deploy" => [ "deploy" ],
      "redeploy" => [ "redeploy" ],
      "setup" => [ "setup" ]
    }.freeze

    def initialize(project)
      @project = project
    end

    def build(action_name)
      action = ACTIONS.fetch(action_name.to_s) { raise ArgumentError, "Unsupported Kamal action" }

      [ "bundle", "exec", "kamal", *action ]
    end
  end
end
