module Kamal
  class CommandBuilder
    ACTIONS = {
      "deploy" => [ "deploy" ],
      "redeploy" => [ "redeploy" ],
      "setup" => [ "setup" ],
      "rollback" => [ "rollback" ]
    }.freeze

    def initialize(project)
      @project = project
    end

    def build(action_name, version: nil)
      action = ACTIONS.fetch(action_name.to_s) { raise ArgumentError, "Unsupported Kamal action" }
      if action_name.to_s == "rollback"
        raise ArgumentError, "Rollback version is required" if version.blank?

        action += [ version.to_s ]
      end

      [ "bundle", "exec", "kamal", *action ]
    end
  end
end
