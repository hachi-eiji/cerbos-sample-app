# frozen_string_literal: true

class CerbosAdmin
  class RolePolicy
    attr_accessor :role_name, :company, :rules, :version

    def initialize(role_name, company, rules, version = "default")
      @role_name = role_name
      @company = company
      @rules = rules
      @version = version
    end

    def to_hash
      {
        scope: "company.#{company.id}",
        role: role_name,
        version:,
        rules:,
      }
    end
  end

  class RolePolicyRule
    attr_accessor :resource, :allow_actions

    def initialize(resource, allow_actions)
      @resource = resource
      @allow_actions = allow_actions
    end

    def to_hash
      {
        resource:,
        allowActions: allow_actions
      }
    end
  end

  class << self
    def add_role_policy(role_policy)
      policy = {
        apiVersion: "api.cerbos.dev/v1",
        rolePolicy: role_policy.to_hash,
      }
      add_policy(policy)
    end

    def add_policy(policy)
      HTTP.basic_auth(user: "admin", pass: "password")
          .post("http://127.0.0.1:3592/admin/policy", json: { policies: [policy] })
    end

    def update_policy(policy)
      HTTP.basic_auth(user: "admin", pass: "password")
          .put("http://127.0.0.1:3592/admin/policy", json: { policies: [policy] })
    end
  end
end
