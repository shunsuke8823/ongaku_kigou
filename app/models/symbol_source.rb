class SymbolSource < ApplicationRecord
  belongs_to :musical_symbol
  belongs_to :source

  validates :musical_symbol_id, uniqueness: { scope: :source_id }
end
