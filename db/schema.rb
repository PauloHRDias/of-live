# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_02_184244) do
  create_table "accounts", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "external_id"
    t.string "institution"
    t.string "account_type"
    t.integer "last_balance"
    t.string "currency"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["external_id"], name: "index_accounts_on_external_id", unique: true
    t.index ["user_id"], name: "index_accounts_on_user_id"
  end

  create_table "cartaos", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "source", default: "manual", null: false
    t.string "institution", null: false
    t.string "brand"
    t.integer "limit_cents", default: 0, null: false
    t.integer "used_limit_cents", default: 0, null: false
    t.integer "current_invoice_cents", default: 0, null: false
    t.date "due_date"
    t.integer "outstanding_balance_cents", default: 0, null: false
    t.string "external_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["external_id"], name: "index_cartaos_on_external_id"
    t.index ["user_id"], name: "index_cartaos_on_user_id"
  end

  create_table "consents", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "external_id"
    t.string "scope"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["external_id"], name: "index_consents_on_external_id", unique: true
    t.index ["user_id"], name: "index_consents_on_user_id"
  end

  create_table "emprestimos", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "source", default: "manual", null: false
    t.string "institution", null: false
    t.string "modality"
    t.integer "original_amount_cents", default: 0, null: false
    t.integer "outstanding_balance_cents", default: 0, null: false
    t.decimal "interest_rate", precision: 8, scale: 4
    t.integer "installments_total"
    t.integer "installments_paid"
    t.date "next_due_date"
    t.string "external_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["external_id"], name: "index_emprestimos_on_external_id"
    t.index ["user_id"], name: "index_emprestimos_on_user_id"
  end

  create_table "investimentos", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "source", default: "manual", null: false
    t.string "institution", null: false
    t.string "kind"
    t.string "name"
    t.integer "current_value_cents", default: 0, null: false
    t.string "external_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["external_id"], name: "index_investimentos_on_external_id"
    t.index ["user_id"], name: "index_investimentos_on_user_id"
  end

  create_table "negativacoes", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "source", default: "manual", null: false
    t.string "creditor", null: false
    t.string "description"
    t.integer "amount_cents", default: 0, null: false
    t.string "status", default: "ativa", null: false
    t.date "included_at"
    t.date "resolved_at"
    t.string "external_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["external_id"], name: "index_negativacoes_on_external_id"
    t.index ["status"], name: "index_negativacoes_on_status"
    t.index ["user_id"], name: "index_negativacoes_on_user_id"
  end

  create_table "transactions", force: :cascade do |t|
    t.integer "account_id", null: false
    t.string "external_id"
    t.date "date"
    t.integer "amount_cents"
    t.string "merchant_name"
    t.string "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["account_id"], name: "index_transactions_on_account_id"
    t.index ["external_id"], name: "index_transactions_on_external_id", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "open_finance_token"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "accounts", "users"
  add_foreign_key "cartaos", "users"
  add_foreign_key "consents", "users"
  add_foreign_key "emprestimos", "users"
  add_foreign_key "investimentos", "users"
  add_foreign_key "negativacoes", "users"
  add_foreign_key "transactions", "accounts"
end
