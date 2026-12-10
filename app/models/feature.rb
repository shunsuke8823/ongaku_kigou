class Feature < ApplicationRecord
  has_many :symbol_features, dependent: :destroy
  has_many :musical_symbols, through: :symbol_features

  validates :name, presence: true, uniqueness: true
  validates :feature_image, presence: true, uniqueness: true
  validates :position, presence: true, uniqueness: true
  validates :furigana, presence: true
end
