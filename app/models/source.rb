class Source < ApplicationRecord
  has_many :symbol_sources, dependent: :destroy
  has_many :musical_symbols, through: :symbol_sources

  validates :title, presence: true, uniqueness: { scope: [ :author, :publisher ] }
  validates :author, presence: true
  validates :publisher, presence: true
end
