class SymbolFeature < ApplicationRecord
  belongs_to :musical_symbol
  belongs_to :feature

  validates :musical_symbol_id, uniqueness: { scope: :feature_id }
end
