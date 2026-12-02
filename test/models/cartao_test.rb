require "test_helper"

class CartaoTest < ActiveSupport::TestCase
  setup do
    @user = User.create!(email: "c@example.com", password: "12345678", password_confirmation: "12345678")
  end

  test "valid with required fields" do
    c = Cartao.new(user: @user, institution: "Banco", source: "manual")
    assert c.valid?
  end
end
