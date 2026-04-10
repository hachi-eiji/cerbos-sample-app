class Customer < ApplicationRecord
  belongs_to :company
  has_many :customers_customer_roles, dependent: :destroy
  has_many :customer_roles, through: :customers_customer_roles
end
