class RemoveReleaseYearFromVinyls < ActiveRecord::Migration[8.0]
  def change
    remove_column :vinyls, :release_year, :date
  end
end
