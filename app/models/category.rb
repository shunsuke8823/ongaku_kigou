class Category < ApplicationRecord
  has_many :symbol_categories, dependent: :destroy
  has_many :musical_symbols, through: :symbol_categories

  validates :name, presence: true, uniqueness: true
  validates :category_image, presence: true, uniqueness: true
  validates :position, presence: true, uniqueness: true
  validates :furigana, presence: true
end
