class InvestimentosController < ApplicationController
  before_action :authenticate_user!

  def create
    attrs = investimento_params
    attrs[:current_value_cents] = reais_to_cents(params.dig(:investimento, :current_value_reais)) if params.dig(:investimento, :current_value_reais).present?
    @investimento = current_user.investimentos.build(attrs)
    if @investimento.save
      redirect_to overview_path, notice: "Investimento adicionado."
    else
      redirect_to overview_path, alert: @investimento.errors.full_messages.to_sentence
    end
  end

  def destroy
    current_user.investimentos.find(params[:id]).destroy
    redirect_to overview_path, notice: "Investimento removido."
  end

  private

  def investimento_params
    params.require(:investimento).permit(:source, :institution, :kind, :name, :current_value_cents, :external_id)
  end

  def reais_to_cents(value)
    (value.to_s.tr(",", ".").to_f * 100).round
  end
end
