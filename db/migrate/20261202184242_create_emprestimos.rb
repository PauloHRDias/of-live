class CreateEmprestimos < ActiveRecord::Migration[8.1]
  def change
    create_table :emprestimos do |t|
      t.references :user, null: false, foreign_key: true
      t.string :source, null: false, default: "manual"
      t.string :institution, null: false
      t.string :modality
      t.integer :original_amount_cents, null: false, default: 0
      t.integer :outstanding_balance_cents, null: false, default: 0
      t.decimal :interest_rate, precision: 8, scale: 4
      t.integer :installments_total
      t.integer :installments_paid
      t.date :next_due_date
      t.string :external_id

      t.timestamps
    end
    add_index :emprestimos, :external_id
  end
end
