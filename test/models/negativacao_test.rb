require "test_helper"

class NegativacaoTest < ActiveSupport::TestCase
  setup do
    @user = User.create!(email: "n@example.com", password: "12345678", password_confirmation: "12345678")
  end

  test "valid with required fields" do
    n = Negativacao.new(user: @user, creditor: "Banco X", source: "serasa", status: "ativa", amount_cents: 1000)
    assert n.valid?
  end

  test "invalid without creditor" do
    n = Negativacao.new(user: @user, source: "manual", status: "ativa", amount_cents: 1000)
    assert_not n.valid?
  end

  test "ativas scope" do
    Negativacao.create!(user: @user, creditor: "A", source: "manual", status: "ativa", amount_cents: 100)
    Negativacao.create!(user: @user, creditor: "B", source: "manual", status: "baixada", amount_cents: 100)
    assert_equal 1, @user.negativacoes.ativas.count
  end
end
