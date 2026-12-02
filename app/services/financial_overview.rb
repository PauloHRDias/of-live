class FinancialOverview
  attr_reader :user

  def initialize(user)
    @user = user
  end

  def negativacoes
    @negativacoes ||= user.negativacoes.order(included_at: :desc, created_at: :desc)
  end

  def emprestimos
    @emprestimos ||= user.emprestimos.order(next_due_date: :asc, created_at: :desc)
  end

  def cartaos
    @cartaos ||= user.cartaos.order(due_date: :asc, created_at: :desc)
  end

  def investimentos
    @investimentos ||= user.investimentos.order(institution: :asc, created_at: :desc)
  end

  def passivo_negativacoes_cents
    negativacoes.ativas.sum(:amount_cents)
  end

  def passivo_emprestimos_cents
    emprestimos.sum(:outstanding_balance_cents)
  end

  def passivo_cartaos_cents
    cartaos.sum(:outstanding_balance_cents)
  end

  def passivo_total_cents
    passivo_negativacoes_cents + passivo_emprestimos_cents + passivo_cartaos_cents
  end

  def ativo_investimentos_cents
    investimentos.sum(:current_value_cents)
  end

  def ativo_contas_cents
    user.accounts.sum(:last_balance)
  end

  def ativo_total_cents
    ativo_investimentos_cents + ativo_contas_cents
  end

  def patrimonio_liquido_cents
    ativo_total_cents - passivo_total_cents
  end

  def alertas
    alerts = []
    negativacoes.ativas.find_each do |n|
      alerts << { tipo: "negativacao", nivel: "alto", mensagem: "Negativação ativa: #{n.creditor} (#{format_money(n.amount_cents)})" }
    end
    cartaos.find_each do |c|
      next if c.limit_cents.to_i <= 0
      uso = c.used_limit_cents.to_f / c.limit_cents
      if uso >= 0.9
        alerts << { tipo: "limite", nivel: "alto", mensagem: "Limite quase estourado: #{c.institution} #{c.brand} (#{(uso * 100).round}%)" }
      end
      if c.due_date && c.due_date <= Date.current + 7 && c.current_invoice_cents.to_i > 0
        alerts << { tipo: "vencimento", nivel: "medio", mensagem: "Fatura próxima: #{c.institution} vence em #{I18n.l(c.due_date)}" }
      end
    end
    emprestimos.find_each do |e|
      if e.next_due_date && e.next_due_date <= Date.current + 7 && e.outstanding_balance_cents.to_i > 0
        alerts << { tipo: "vencimento", nivel: "medio", mensagem: "Parcela próxima: #{e.institution} vence em #{I18n.l(e.next_due_date)}" }
      end
      if e.interest_rate.to_f >= 5.0
        alerts << { tipo: "juros", nivel: "medio", mensagem: "Juros altos: #{e.institution} (#{e.interest_rate}% a.m.)" }
      end
    end
    alerts
  end

  def distribuicao_passivo
    [
      { label: "Negativações", value: passivo_negativacoes_cents },
      { label: "Empréstimos", value: passivo_emprestimos_cents },
      { label: "Cartões", value: passivo_cartaos_cents }
    ].reject { |i| i[:value].to_i <= 0 }
  end

  private

  def format_money(cents)
    format("R$ %.2f", cents.to_i / 100.0)
  end
end
