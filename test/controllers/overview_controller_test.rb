require "test_helper"

class OverviewControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "redirects when not signed in" do
    get overview_path
    assert_redirected_to new_user_session_path
  end

  test "renders when signed in" do
    user = User.create!(email: "ovc@example.com", password: "12345678", password_confirmation: "12345678")
    sign_in user
    get overview_path
    assert_response :success
    assert_match "Visão agregada", response.body
  end

  test "creates negativacao" do
    user = User.create!(email: "ovc2@example.com", password: "12345678", password_confirmation: "12345678")
    sign_in user
    assert_difference "Negativacao.count", 1 do
      post negativacoes_path, params: { negativacao: { creditor: "Serasa", source: "serasa", status: "ativa", amount_reais: "123.45" } }
    end
    assert_redirected_to overview_path
    assert_equal 12345, Negativacao.last.amount_cents
  end
end
