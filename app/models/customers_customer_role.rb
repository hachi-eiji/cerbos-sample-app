# frozen_string_literal: true

class CustomersCustomerRole < ApplicationRecord
  belongs_to :customer
  belongs_to :customer_role
end
