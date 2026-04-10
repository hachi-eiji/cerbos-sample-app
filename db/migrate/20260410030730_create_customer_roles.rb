class CreateCustomerRoles < ActiveRecord::Migration[8.1]
  def change
    create_table :customer_roles, comment: '', id: { primary_key: true, type: 'bigint AUTO_RANDOM(5, 54)', auto_increment: false } do |t|
      t.string :name, null: false
      t.string :policy_id, null: false
      t.timestamps
    end
  end
end
