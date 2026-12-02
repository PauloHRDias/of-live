class Investimento < ApplicationRecord
  belongs_to :user

  SOURCES = %w[serasa acerto manual importacao open_finance].freeze

  validates :institution, presence: true
  validates :source, inclusion: { in: SOURCES }
  validates :current_value_cents, numericality: { greater_than_or_equal_to: 0 }
end
