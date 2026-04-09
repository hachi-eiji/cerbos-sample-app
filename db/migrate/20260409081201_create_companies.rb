class CreateCompanies < ActiveRecord::Migration[8.1]
  def change
    create_table :companies, comment: '会社名', id: { primary_key: true, type: 'bigint AUTO_RANDOM(5, 54)', auto_increment: false } do |t|
      t.string :name, null: false
      t.timestamps
    end
  end
end
