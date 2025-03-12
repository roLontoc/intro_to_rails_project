class CreateVinyls < ActiveRecord::Migration[8.0]
  def change
    create_table :vinyls do |t|
      t.string :title
      t.date :release_year
      t.string :condition
      t.references :artist, null: false, foreign_key: true

      t.timestamps
    end
  end
end
