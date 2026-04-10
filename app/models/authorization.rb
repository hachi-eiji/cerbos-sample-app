# frozen_string_literal: true

class Authorization
  class << self
    def check!(customer:, resource_kind:, action:)
      cerbos_client.check_resource(
        principal: build_principal(customer),
        resource: build_resource(customer, resource_kind, action),
        actions: [action],
      )
    end

    private

    def cerbos_client
      @client ||= Cerbos::Client.new(
        "127.0.0.1:3593",
        tls: false
      )
    end

    def build_principal(customer)
      Cerbos::Input::Principal.new(
        id: customer.id.to_s,
        roles: customer.customer_roles.pluck(:name)
      )
    end

    def build_resource(customer, kind, action)
      Cerbos::Input::Resource.new(
        kind:,
        id: action,
        scope: "company_#{customer.company.id}"
      )
    end
  end
end
