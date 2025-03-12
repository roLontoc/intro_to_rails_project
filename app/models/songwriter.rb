class Songwriter < ApplicationRecord
  belongs_to :song
  belongs_to :songwriter_name


  validates :song_id, presence: true
  validates :songwriter_name_id, presence: true
end
