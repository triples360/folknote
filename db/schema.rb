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

ActiveRecord::Schema[8.1].define(version: 2025_12_31_182616) do
  create_table "access_controls", force: :cascade do |t|
    t.integer "access_type"
    t.datetime "created_at", null: false
    t.integer "page_id", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["page_id"], name: "index_access_controls_on_page_id"
    t.index ["user_id"], name: "index_access_controls_on_user_id"
  end

  create_table "pages", force: :cascade do |t|
    t.string "contents"
    t.datetime "created_at", null: false
    t.boolean "is_enc"
    t.string "title"
    t.datetime "updated_at", null: false
    t.integer "user_id", foreign_key: { on_delete: :cascade }
    t.index ["user_id"], name: "index_pages_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "access_controls", "pages"
  add_foreign_key "access_controls", "users"
  add_foreign_key "pages", "users"
end
