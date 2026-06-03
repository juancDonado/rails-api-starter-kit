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

ActiveRecord::Schema[8.1].define(version: 2026_05_27_210901) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "users", force: :cascade do |t|
    t.integer "age", null: false
    t.datetime "created_at", null: false
    t.string "email", limit: 100, null: false
    t.string "first_lastname", limit: 50, null: false
    t.string "first_name", limit: 50, null: false
    t.string "phone_number", limit: 20, null: false
    t.string "second_lastname", limit: 50, null: false
    t.string "second_name", limit: 50
    t.boolean "status", default: true, null: false
    t.datetime "updated_at", null: false
    t.string "user_status_code", default: "USERACT", null: false
    t.index ["email", "phone_number"], name: "index_users_on_email_and_phone_number"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["phone_number"], name: "index_users_on_phone_number", unique: true
    t.index ["user_status_code"], name: "index_users_on_user_status_code"
  end
end
