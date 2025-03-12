class CreateSongwriters < ActiveRecord::Migration[8.0]
  def change
    create_table :songwriters do |t|
      t.references :song, null: false, foreign_key: true
      t.references :songwriter_name, null: false, foreign_key: true

      t.timestamps
    end
  end
end
