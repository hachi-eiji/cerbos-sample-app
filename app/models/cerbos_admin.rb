# frozen_string_literal: true

class CerbosAdmin
  class << self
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
