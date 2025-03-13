class Vinyl < ApplicationRecord
  belongs_to :artist

  has_many :songs
  has_many :vinyl_genres
  has_many :genres, through: :vinyl_genres

  validates :title, presence: true
  validates :release_year, presence: true, numericality: { only_integer: true, greater_than: 1800 }
end
