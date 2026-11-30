class Category < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :category_image, presence: true, uniqueness: true
  validates :position, presence: true, uniqueness: true
end
