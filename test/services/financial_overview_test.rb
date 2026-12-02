require "test_helper"

class FinancialOverviewTest < ActiveSupport::TestCase
  setup do
    @user = User.create!(email: "ov@example.com", password: "12345678", password_confirmation: "12345678")
  end

  test "computes totals" do
    @user.negativacoes.create!(creditor: "X", source: "serasa", status: "ativa", amount_cents: 100_00)
    @user.emprestimos.create!(institution: "B", source: "manual", outstanding_balance_cents: 200_00)
    @user.cartaos.create!(institution: "C", source: "manual", outstanding_balance_cents: 50_00)
    @user.investimentos.create!(institution: "I", source: "manual", current_value_cents: 500_00)
    @user.accounts.create!(external_id: "acc-1", institution: "Bank", currency: "BRL", last_balance: 30_00)

    ov = FinancialOverview.new(@user)
    assert_equal 350_00, ov.passivo_total_cents
    assert_equal 530_00, ov.ativo_total_cents
    assert_equal 180_00, ov.patrimonio_liquido_cents
  end
end
