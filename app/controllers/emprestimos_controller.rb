class EmprestimosController < ApplicationController
  before_action :authenticate_user!

  def create
    attrs = emprestimo_params
    attrs[:original_amount_cents] = reais_to_cents(params.dig(:emprestimo, :original_amount_reais)) if params.dig(:emprestimo, :original_amount_reais).present?
    attrs[:outstanding_balance_cents] = reais_to_cents(params.dig(:emprestimo, :outstanding_balance_reais)) if params.dig(:emprestimo, :outstanding_balance_reais).present?
    @emprestimo = current_user.emprestimos.build(attrs)
    if @emprestimo.save
      redirect_to overview_path, notice: "Empréstimo adicionado."
    else
      redirect_to overview_path, alert: @emprestimo.errors.full_messages.to_sentence
    end
  end

  def destroy
    current_user.emprestimos.find(params[:id]).destroy
    redirect_to overview_path, notice: "Empréstimo removido."
  end

  private

  def emprestimo_params
    params.require(:emprestimo).permit(:source, :institution, :modality, :original_amount_cents, :outstanding_balance_cents, :interest_rate, :installments_total, :installments_paid, :next_due_date, :external_id)
  end

  def reais_to_cents(value)
    (value.to_s.tr(",", ".").to_f * 100).round
  end
end
