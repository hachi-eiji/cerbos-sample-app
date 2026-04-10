class CreateCustomersCustomerRoles < ActiveRecord::Migration[8.1]
  def change
    create_table :customers_customer_roles, comment: '', id: { primary_key: true, type: 'bigint AUTO_RANDOM(5, 54)', auto_increment: false } do |t|
      t.references :customer, null: false, foreign_key: { on_delete: :cascade }
      t.references :customer_role, null: false, foreign_key: { on_delete: :cascade }
      t.timestamps
    end
  end
end
