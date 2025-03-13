class Song < ApplicationRecord
  belongs_to :vinyl

  belongs_to :vinyl
  has_many :songwriters
  has_many :songwriter_names, through: :songwriters

  validates :title, presence: true
  validates :lyrics, length: { maximum: 3000 }
end
