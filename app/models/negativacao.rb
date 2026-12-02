class Negativacao < ApplicationRecord
  self.table_name = "negativacoes"

  belongs_to :user

  SOURCES = %w[serasa acerto manual importacao].freeze
  STATUSES = %w[ativa baixada].freeze

  validates :creditor, presence: true
  validates :source, inclusion: { in: SOURCES }
  validates :status, inclusion: { in: STATUSES }
  validates :amount_cents, numericality: { greater_than_or_equal_to: 0 }

  scope :ativas, -> { where(status: "ativa") }
end
