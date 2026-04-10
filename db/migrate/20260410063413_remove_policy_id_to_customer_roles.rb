class RemovePolicyIdToCustomerRoles < ActiveRecord::Migration[8.1]
  def change
    remove_column :customer_roles, :policy_id
  end
end
