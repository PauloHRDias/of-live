require "test_helper"

class EmprestimoTest < ActiveSupport::TestCase
  setup do
    @user = User.create!(email: "e@example.com", password: "12345678", password_confirmation: "12345678")
  end

  test "valid with required fields" do
    e = Emprestimo.new(user: @user, institution: "Banco", source: "manual", outstanding_balance_cents: 5000)
    assert e.valid?
  end

  test "invalid without institution" do
    e = Emprestimo.new(user: @user, source: "manual", outstanding_balance_cents: 5000)
    assert_not e.valid?
  end
end
