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

ActiveRecord::Schema[8.1].define(version: 2026_12_11_030312) do
  create_table "support_records", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "support_request_id", null: false
    t.text "content", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["support_request_id"], name: "index_support_records_on_support_request_id"
    t.index ["user_id"], name: "index_support_records_on_user_id"
  end

  create_table "support_requests", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "title", null: false
    t.string "category", null: false
    t.text "description", null: false
    t.string "address"
    t.string "status", default: "未対応", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_support_requests_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "name", null: false
    t.string "email", null: false
    t.string "password_digest", null: false
    t.string "address", null: false
    t.string "role", default: "resident", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "support_records", "support_requests"
  add_foreign_key "support_records", "users"
  add_foreign_key "support_requests", "users"
end
