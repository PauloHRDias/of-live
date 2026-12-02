require "test_helper"

class InvestimentoTest < ActiveSupport::TestCase
  setup do
    @user = User.create!(email: "i@example.com", password: "12345678", password_confirmation: "12345678")
  end

  test "valid with required fields" do
    i = Investimento.new(user: @user, institution: "Corretora", source: "manual", current_value_cents: 10000)
    assert i.valid?
  end
end
