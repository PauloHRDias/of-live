class CreateCartaos < ActiveRecord::Migration[8.1]
  def change
    create_table :cartaos do |t|
      t.references :user, null: false, foreign_key: true
      t.string :source, null: false, default: "manual"
      t.string :institution, null: false
      t.string :brand
      t.integer :limit_cents, null: false, default: 0
      t.integer :used_limit_cents, null: false, default: 0
      t.integer :current_invoice_cents, null: false, default: 0
      t.date :due_date
      t.integer :outstanding_balance_cents, null: false, default: 0
      t.string :external_id

      t.timestamps
    end
    add_index :cartaos, :external_id
  end
end
