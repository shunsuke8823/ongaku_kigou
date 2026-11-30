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

ActiveRecord::Schema[8.1].define(version: 2026_11_30_055534) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "features", force: :cascade do |t|
    t.string "name", null: false
    t.string "feature_image", null: false
    t.integer "position", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["feature_image"], name: "index_features_on_feature_image", unique: true
    t.index ["name"], name: "index_features_on_name", unique: true
    t.index ["position"], name: "index_features_on_position", unique: true
  end

  create_table "musical_symbols", force: :cascade do |t|
    t.string "name", null: false
    t.string "furigana", null: false
    t.string "symbol_image", null: false
    t.text "official_meaning", null: false
    t.text "child_meaning", null: false
    t.text "playing_point", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_musical_symbols_on_name", unique: true
  end
end
