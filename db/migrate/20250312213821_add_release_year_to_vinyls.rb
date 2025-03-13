class AddReleaseYearToVinyls < ActiveRecord::Migration[8.0]
  def change
    add_column :vinyls, :release_year, :integer
  end
end
