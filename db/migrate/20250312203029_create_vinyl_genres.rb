class CreateVinylGenres < ActiveRecord::Migration[8.0]
  def change
    create_table :vinyl_genres do |t|
      t.references :vinyl, null: false, foreign_key: true
      t.references :genre, null: false, foreign_key: true

      t.timestamps
    end
  end
end
