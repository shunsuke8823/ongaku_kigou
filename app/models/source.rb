class Source < ApplicationRecord
  validates :title, presence: true
  validates :author, presence: true
  validates :publisher, presence: true
  validates :title, uniqueness: { scope: [ :author, :publisher ] }
end
