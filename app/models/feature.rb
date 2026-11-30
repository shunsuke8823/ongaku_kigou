class Feature < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :feature_image, presence: true, uniqueness: true
  validates :position, presence: true, uniqueness: true
end
