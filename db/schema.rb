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

ActiveRecord::Schema[8.1].define(version: 2026_04_20_071816) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "events", force: :cascade do |t|
    t.boolean "availability"
    t.string "billetto_id"
    t.string "category"
    t.string "city"
    t.string "country"
    t.string "country_code"
    t.datetime "created_at", null: false
    t.string "currency"
    t.text "description"
    t.datetime "enddate"
    t.string "image_link"
    t.string "kind"
    t.string "organiser_name"
    t.integer "price_in_cents"
    t.datetime "startdate"
    t.string "state"
    t.string "title"
    t.datetime "updated_at", null: false
    t.string "url"
    t.index ["billetto_id"], name: "index_events_on_billetto_id", unique: true
    t.index ["startdate"], name: "index_events_on_startdate"
    t.index ["state"], name: "index_events_on_state"
  end
end
