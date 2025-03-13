require "csv"

Artist.delete_all
# Vinyl.delete_all
Genre.delete_all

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

# GENRES
genreFile = Rails.root.join('db/genre.csv')

genreCSV = File.read(genreFile)

genres = CSV.parse(genreCSV, headers: true)

genres.each do |genre|
  new_genre = Genre.create(
    name: genre["name"]
  )
end

# VINYLS
vinylFile = Rails.root.join('db/vinyl.csv')

vinylCSV = File.read(vinylFile)

vinyls = CSV.parse(vinylCSV, headers: true)

vinyls.each do |vinyl|
  new_vinyl = Vinyl.create(
   title: vinyl["title"],
   condition: vinyl["condition"],
   release_year: vinyl["release_year"],
   artist_id: vinyl["artist_id"]
  )
end


# vinylGenreFile = Rails.root.join('db/vinyl_genre.csv')

# vinylGenreCSV = File.read(vinylGenreFile)

# vinylGenres = CSV.parse(vinylGenreCSV, headers: true)

# vinylGenres.each do |vinylGenre|
# new_vinylGenre = VinylGenre.create(
#  vinyl_id: vinylGenre["vinyl_id"],
# genre_id: vinylGenre["genre_id"]
# )
# end






puts "There are #{Artist.count} Artists."
puts "There are #{Genre.count} Genres."
