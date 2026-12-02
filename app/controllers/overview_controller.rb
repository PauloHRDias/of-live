class OverviewController < ApplicationController
  before_action :authenticate_user!

  def index
    @overview = FinancialOverview.new(current_user)
    @negativacao = Negativacao.new
    @emprestimo = Emprestimo.new
    @cartao = Cartao.new
    @investimento = Investimento.new
  end
end
