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

ActiveRecord::Schema[8.1].define(version: 2026_01_07_163737) do
  create_table "aircraft_types", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.float "length"
    t.string "manufacturer"
    t.string "model"
    t.text "svg_shape"
    t.datetime "updated_at", null: false
    t.float "wingspan"
  end

  create_table "aircrafts", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "aircraft_type_id", null: false
    t.datetime "created_at", null: false
    t.string "status"
    t.string "tail_number"
    t.datetime "updated_at", null: false
    t.index ["aircraft_type_id"], name: "index_aircrafts_on_aircraft_type_id"
  end

  create_table "hangar_positions", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "aircraft_id", null: false
    t.datetime "created_at", null: false
    t.date "end_date"
    t.bigint "hangar_id", null: false
    t.float "rotation"
    t.date "start_date"
    t.datetime "updated_at", null: false
    t.float "x"
    t.float "y"
    t.index ["aircraft_id"], name: "index_hangar_positions_on_aircraft_id"
    t.index ["hangar_id"], name: "index_hangar_positions_on_hangar_id"
  end

  create_table "hangars", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.float "height"
    t.string "name"
    t.text "svg_layout"
    t.datetime "updated_at", null: false
    t.float "width"
  end

  add_foreign_key "aircrafts", "aircraft_types"
  add_foreign_key "hangar_positions", "aircrafts"
  add_foreign_key "hangar_positions", "hangars"
end
