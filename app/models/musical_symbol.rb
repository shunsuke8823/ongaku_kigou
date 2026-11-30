class MusicalSymbol < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :furigana, presence: true
  validates :symbol_image, presence: true
  validates :official_meaning, presence: true
  validates :child_meaning, presence: true
  validates :playing_point, presence: true

  has_many :symbol_features, dependent: :destroy
  has_many :features, through: :symbol_features
  has_many :symbol_categories, dependent: :destroy
  has_many :categories, through: :symbol_categories
end
