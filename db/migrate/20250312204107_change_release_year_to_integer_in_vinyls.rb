class ChangeReleaseYearToIntegerInVinyls < ActiveRecord::Migration[8.0]
  def change
    change_column :vinyls, :release_year, :integer
  end
end
