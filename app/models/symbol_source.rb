class SymbolSource < ApplicationRecord
  belongs_to :musical_symbol
  belongs_to :source

  validates :page, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true
  validates :musical_symbol_id, uniqueness: { scope: :source_id }
end
