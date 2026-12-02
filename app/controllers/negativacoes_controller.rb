class NegativacoesController < ApplicationController
  before_action :authenticate_user!

  def create
    attrs = negativacao_params
    attrs[:amount_cents] = reais_to_cents(params.dig(:negativacao, :amount_reais)) if params.dig(:negativacao, :amount_reais).present?
    @negativacao = current_user.negativacoes.build(attrs)
    if @negativacao.save
      redirect_to overview_path, notice: "Negativação adicionada."
    else
      redirect_to overview_path, alert: @negativacao.errors.full_messages.to_sentence
    end
  end

  def destroy
    current_user.negativacoes.find(params[:id]).destroy
    redirect_to overview_path, notice: "Negativação removida."
  end

  private

  def negativacao_params
    params.require(:negativacao).permit(:source, :creditor, :description, :amount_cents, :status, :included_at, :resolved_at, :external_id)
  end

  def reais_to_cents(value)
    (value.to_s.tr(",", ".").to_f * 100).round
  end
end
