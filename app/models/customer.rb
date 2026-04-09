class Customer < ApplicationRecord
  belongs_to :company

  enum :role, {
    admin: 0,
    employee: 1,
    guest: 2,
  }, prefix: true, validate: false
end
