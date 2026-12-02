class CreateInvestimentos < ActiveRecord::Migration[8.1]
  def change
    create_table :investimentos do |t|
      t.references :user, null: false, foreign_key: true
      t.string :source, null: false, default: "manual"
      t.string :institution, null: false
      t.string :kind
      t.string :name
      t.integer :current_value_cents, null: false, default: 0
      t.string :external_id

      t.timestamps
    end
    add_index :investimentos, :external_id
  end
end
