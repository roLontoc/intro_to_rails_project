class SongwriterName < ApplicationRecord
  has_many :songwriters
  has_many :songs, through: :songwriters

  validates :name, presence: true, uniqueness: true
end
