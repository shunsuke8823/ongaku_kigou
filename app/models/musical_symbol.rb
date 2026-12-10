class MusicalSymbol < ApplicationRecord
  has_many :symbol_features, dependent: :destroy
  has_many :features, through: :symbol_features
  has_many :symbol_categories, dependent: :destroy
  has_many :categories, through: :symbol_categories
  has_many :symbol_sources, dependent: :destroy
  has_many :sources, through: :symbol_sources

  scope :with_all_features, ->(feature_ids) {
    joins(:features)
    .where(features: { id: feature_ids })
    .group("musical_symbols.id")
    .having("COUNT(*) = ?", feature_ids.count)
  }

  validates :name, presence: true, uniqueness: true
  validates :furigana, presence: true
  validates :symbol_image, presence: true
  validates :official_meaning, presence: true
  validates :child_meaning, presence: true
  validates :playing_point, presence: true
end
