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

ActiveRecord::Schema[8.0].define(version: 2025_06_22_035837) do
  create_table "departments", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name", null: false
    t.string "code", null: false
    t.string "location", null: false
    t.boolean "is_active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_departments_on_code", unique: true
    t.check_constraint "`location` in (_utf8mb4'New York',_utf8mb4'San Francisco',_utf8mb4'London')", name: "location_check_constraint"
    t.check_constraint "char_length(`code`) >= 1", name: "code_min_length"
    t.check_constraint "char_length(`name`) >= 1", name: "name_min_length"
  end

  create_table "employees", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "first_name", null: false
    t.string "last_name", null: false
    t.string "title", null: false
    t.bigint "department_id"
    t.string "email", null: false
    t.string "country_code", null: false
    t.string "phone_number", null: false
    t.boolean "is_active", default: true
    t.date "hire_date", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["department_id"], name: "index_employees_on_department_id"
    t.index ["email"], name: "index_employees_on_email", unique: true
    t.check_constraint "regexp_like(`country_code`,_utf8mb4'^[0-9]{1,4}$')", name: "country_code_format"
    t.check_constraint "regexp_like(`email`,_utf8mb4'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+.[A-Za-z]{2,}$')", name: "email_format"
    t.check_constraint "regexp_like(`phone_number`,_utf8mb4'^[0-9]{7,15}$')", name: "phone_number_format"
  end

  add_foreign_key "employees", "departments", on_delete: :cascade
end
