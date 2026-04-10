class CustomerRole < ApplicationRecord
  has_many :customers_customer_roles, dependent: :destroy
end
