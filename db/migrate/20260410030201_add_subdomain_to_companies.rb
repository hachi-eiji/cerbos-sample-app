class AddSubdomainToCompanies < ActiveRecord::Migration[8.1]
  def change
    add_columns :companies, :subdomain, type: :string, null: false
  end
end
