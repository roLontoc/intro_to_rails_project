require "csv"

Songwriter.delete_all
ActiveRecord::Base.connection.execute("DELETE FROM sqlite_sequence WHERE name = 'songwriters'")

VinylGenre.delete_all
ActiveRecord::Base.connection.execute("DELETE FROM sqlite_sequence WHERE name = 'vinyl_genres'")

Song.delete_all
ActiveRecord::Base.connection.execute("DELETE FROM sqlite_sequence WHERE name = 'songs'")

Vinyl.delete_all
ActiveRecord::Base.connection.execute("DELETE FROM sqlite_sequence WHERE name = 'vinyls'")

Artist.delete_all
ActiveRecord::Base.connection.execute("DELETE FROM sqlite_sequence WHERE name = 'artists'") # makes the id go back to 1

Genre.delete_all
ActiveRecord::Base.connection.execute("DELETE FROM sqlite_sequence WHERE name = 'genres'")

SongwriterName.delete_all
ActiveRecord::Base.connection.execute("DELETE FROM sqlite_sequence WHERE name = 'songwriter_names'")

# Artists
artistFile = Rails.root.join('db/artist.csv')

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

# SONGS
songFile = Rails.root.join('db/song.csv')

songCSV = File.read(songFile)

songs = CSV.parse(songCSV, headers: true)

songs.each do |song|
  new_song = Song.create(
   title: song["title"],
   lyrics: song["lyrics"],
   vinyl_id: song["vinyl_id"]
  )
end


# SONGWRITER NAMES
songWritterNameFile = Rails.root.join('db/songwriter_name.csv')

songWritterNameCSV = File.read(songWritterNameFile)

songWrittersNames = CSV.parse(songWritterNameCSV, headers: true)

songWrittersNames.each do |songWrittersName|
    new_songWrittersName = SongwriterName.create(
    name: songWrittersName["name"]
  )
end


# VINYL GENRES
vinylGenreFile = Rails.root.join('db/vinyl_genre.csv')

vinylGenreCSV = File.read(vinylGenreFile)

vinylGenres = CSV.parse(vinylGenreCSV, headers: true)

vinylGenres.each do |vinylGenre|
    new_vinylGenre = VinylGenre.create(
    vinyl_id: vinylGenre["vinyl_id"],
    genre_id: vinylGenre["genre_id"]
  )
end

# SONGWRITERS
songwriterFile = Rails.root.join('db/songwriter.csv')

songwriterCSV = File.read(songwriterFile)

songwriters = CSV.parse(songwriterCSV, headers: true)

songwriters.each do |songwriter|
    new_songwriter = Songwriter.create(
    song_id: songwriter["song_id"],
    songwriter_name_id: songwriter["songwriter_id"]
  )
end







puts "There are #{Artist.count} Artists."
puts "There are #{Genre.count} Genres."
puts "There are #{Vinyl.count} Vinyls."
puts "There are #{SongwriterName.count} Songwriters."
puts "There are #{Song.count} Songs."
puts "There are #{VinylGenre.count} Vinyl Genres."
puts "There are #{Songwriter.count} Songwriter Credits."
