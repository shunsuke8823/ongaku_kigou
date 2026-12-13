class SymbolCategory < ApplicationRecord
  belongs_to :musical_symbol
  belongs_to :category

  validates :musical_symbol_id, uniqueness: { scope: :category_id }
end
