class MusicalSymbol < ApplicationRecord
  has_many :symbol_features, dependent: :destroy
  has_many :features, through: :symbol_features
  has_many :symbol_categories, dependent: :destroy
  has_many :categories, through: :symbol_categories
  has_many :symbol_sources, dependent: :destroy
  has_many :sources, through: :symbol_sources

  def self.normalize(word)
    search_word = word.to_s
    search_word = search_word.tr("ァ-ヶ", "ぁ-ゖ")
    search_word = search_word.gsub(/[・[:space:]]/, "")
    search_word.first(30)
  end

  scope :search_by_name, ->(search_name) {
    search_word = normalize(search_name)
    next none if search_word.empty?

    like_word = "%#{sanitize_sql_like(search_word)}%"
    where("REPLACE(furigana, '・', '') LIKE :like OR REPLACE(name, '・', '') LIKE :like", like: like_word)
    .order(:id)
  }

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
