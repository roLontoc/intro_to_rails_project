# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_03_12_213821) do
  create_table "artists", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "genres", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "songs", force: :cascade do |t|
    t.string "title"
    t.text "lyrics"
    t.integer "vinyl_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["vinyl_id"], name: "index_songs_on_vinyl_id"
  end

  create_table "songwriter_names", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "songwriters", force: :cascade do |t|
    t.integer "song_id", null: false
    t.integer "songwriter_name_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["song_id"], name: "index_songwriters_on_song_id"
    t.index ["songwriter_name_id"], name: "index_songwriters_on_songwriter_name_id"
  end

  create_table "vinyl_genres", force: :cascade do |t|
    t.integer "vinyl_id", null: false
    t.integer "genre_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["genre_id"], name: "index_vinyl_genres_on_genre_id"
    t.index ["vinyl_id"], name: "index_vinyl_genres_on_vinyl_id"
  end

  create_table "vinyls", force: :cascade do |t|
    t.string "title"
    t.string "condition"
    t.integer "artist_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "release_year"
    t.index ["artist_id"], name: "index_vinyls_on_artist_id"
  end

  add_foreign_key "songs", "vinyls"
  add_foreign_key "songwriters", "songs"
  add_foreign_key "songwriters", "songwriter_names"
  add_foreign_key "vinyl_genres", "genres"
  add_foreign_key "vinyl_genres", "vinyls"
  add_foreign_key "vinyls", "artists"
end
