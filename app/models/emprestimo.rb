class Emprestimo < ApplicationRecord
  belongs_to :user

  SOURCES = %w[serasa acerto manual importacao open_finance].freeze

  validates :institution, presence: true
  validates :source, inclusion: { in: SOURCES }
  validates :outstanding_balance_cents, :original_amount_cents, numericality: { greater_than_or_equal_to: 0 }

  scope :abertos, -> { where("outstanding_balance_cents > 0") }
end
