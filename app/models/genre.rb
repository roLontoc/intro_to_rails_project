class Genre < ApplicationRecord
  has_many :vinyl_genres
  has many :vinyls, through: vinyl_genres

  validates :name, presence: true, uniqueness: true
end
