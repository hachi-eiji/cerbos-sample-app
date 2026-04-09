class CreateCustomers < ActiveRecord::Migration[8.1]
  def change
    create_table :customers, comment: '', id: { primary_key: true, type: 'bigint AUTO_RANDOM(5, 54)', auto_increment: false } do |t|
      t.references :company, null: false, foreign_key: { on_delete: :cascade }
      t.string :name, null: false
      t.string :email, null: false, index: { unique: true }
      t.integer :role, null: false
      t.timestamps
    end
  end
end
