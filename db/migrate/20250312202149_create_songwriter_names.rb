class CreateSongwriterNames < ActiveRecord::Migration[8.0]
  def change
    create_table :songwriter_names do |t|
      t.string :name

      t.timestamps
    end
  end
end
