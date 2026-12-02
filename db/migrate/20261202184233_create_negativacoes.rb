class CreateNegativacoes < ActiveRecord::Migration[8.1]
  def change
    create_table :negativacoes do |t|
      t.references :user, null: false, foreign_key: true
      t.string :source, null: false, default: "manual"
      t.string :creditor, null: false
      t.string :description
      t.integer :amount_cents, null: false, default: 0
      t.string :status, null: false, default: "ativa"
      t.date :included_at
      t.date :resolved_at
      t.string :external_id

      t.timestamps
    end
    add_index :negativacoes, :external_id
    add_index :negativacoes, :status
  end
end
