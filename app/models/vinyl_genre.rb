class VinylGenre < ApplicationRecord
  belongs_to :vinyl
  belongs_to :genre

  validates :vinyl_id, presence: true
  validates :genre_id, presence: true
end
