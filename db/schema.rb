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

ActiveRecord::Schema[8.1].define(version: 2026_12_10_100808) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "categories", force: :cascade do |t|
    t.string "name", null: false
    t.string "category_image", null: false
    t.integer "position", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "furigana", null: false
    t.index ["category_image"], name: "index_categories_on_category_image", unique: true
    t.index ["name"], name: "index_categories_on_name", unique: true
    t.index ["position"], name: "index_categories_on_position", unique: true
  end

  create_table "features", force: :cascade do |t|
    t.string "name", null: false
    t.string "feature_image", null: false
    t.integer "position", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "furigana", null: false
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

  create_table "sources", force: :cascade do |t|
    t.string "title", null: false
    t.string "author", null: false
    t.string "publisher", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["title", "author", "publisher"], name: "index_sources_on_title_and_author_and_publisher", unique: true
  end

  create_table "symbol_categories", force: :cascade do |t|
    t.bigint "musical_symbol_id", null: false
    t.bigint "category_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_symbol_categories_on_category_id"
    t.index ["musical_symbol_id", "category_id"], name: "index_symbol_categories_on_musical_symbol_id_and_category_id", unique: true
    t.index ["musical_symbol_id"], name: "index_symbol_categories_on_musical_symbol_id"
  end

  create_table "symbol_features", force: :cascade do |t|
    t.bigint "musical_symbol_id", null: false
    t.bigint "feature_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["feature_id"], name: "index_symbol_features_on_feature_id"
    t.index ["musical_symbol_id", "feature_id"], name: "index_symbol_features_on_musical_symbol_id_and_feature_id", unique: true
    t.index ["musical_symbol_id"], name: "index_symbol_features_on_musical_symbol_id"
  end

  create_table "symbol_sources", force: :cascade do |t|
    t.bigint "musical_symbol_id", null: false
    t.bigint "source_id", null: false
    t.integer "page"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["musical_symbol_id", "source_id"], name: "index_symbol_sources_on_musical_symbol_id_and_source_id", unique: true
    t.index ["musical_symbol_id"], name: "index_symbol_sources_on_musical_symbol_id"
    t.index ["source_id"], name: "index_symbol_sources_on_source_id"
  end

  add_foreign_key "symbol_categories", "categories"
  add_foreign_key "symbol_categories", "musical_symbols"
  add_foreign_key "symbol_features", "features"
  add_foreign_key "symbol_features", "musical_symbols"
  add_foreign_key "symbol_sources", "musical_symbols"
  add_foreign_key "symbol_sources", "sources"
end
