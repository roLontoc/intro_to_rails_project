require "csv"

Artist.delete_all

# Artists
artistFile = Rails.root.join('db/artist.csv')
puts artistFile

artistCSV = File.read(artistFile)

artists = CSV.parse(artistCSV, headers: true)

artists.each do |artist|
  new_artist = Artist.create(
    name: artist["name"]
  )
end

puts "There are #{Artist.count} Artists."
