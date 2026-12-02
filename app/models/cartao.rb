class Cartao < ApplicationRecord
  self.table_name = "cartaos"

  belongs_to :user

  SOURCES = %w[serasa acerto manual importacao open_finance].freeze

  validates :institution, presence: true
  validates :source, inclusion: { in: SOURCES }
  validates :limit_cents, :used_limit_cents, :current_invoice_cents, :outstanding_balance_cents,
            numericality: { greater_than_or_equal_to: 0 }
end
