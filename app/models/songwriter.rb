class Songwriter < ApplicationRecord
  belongs_to :song
  belongs_to :songwriter_name
end
