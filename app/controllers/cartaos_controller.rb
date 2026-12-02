class CartaosController < ApplicationController
  before_action :authenticate_user!

  def create
    attrs = cartao_params
    attrs[:limit_cents] = reais_to_cents(params.dig(:cartao, :limit_reais)) if params.dig(:cartao, :limit_reais).present?
    attrs[:used_limit_cents] = reais_to_cents(params.dig(:cartao, :used_limit_reais)) if params.dig(:cartao, :used_limit_reais).present?
    attrs[:current_invoice_cents] = reais_to_cents(params.dig(:cartao, :current_invoice_reais)) if params.dig(:cartao, :current_invoice_reais).present?
    attrs[:outstanding_balance_cents] = reais_to_cents(params.dig(:cartao, :outstanding_balance_reais)) if params.dig(:cartao, :outstanding_balance_reais).present?
    @cartao = current_user.cartaos.build(attrs)
    if @cartao.save
      redirect_to overview_path, notice: "Cartão adicionado."
    else
      redirect_to overview_path, alert: @cartao.errors.full_messages.to_sentence
    end
  end

  def destroy
    current_user.cartaos.find(params[:id]).destroy
    redirect_to overview_path, notice: "Cartão removido."
  end

  private

  def cartao_params
    params.require(:cartao).permit(:source, :institution, :brand, :limit_cents, :used_limit_cents, :current_invoice_cents, :due_date, :outstanding_balance_cents, :external_id)
  end

  def reais_to_cents(value)
    (value.to_s.tr(",", ".").to_f * 100).round
  end
end
