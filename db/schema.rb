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

ActiveRecord::Schema[8.1].define(version: 2026_01_23_190354) do
  create_table "appointments", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "notes"
    t.integer "patient_id", null: false
    t.integer "provider_id", null: false
    t.datetime "scheduled_at", null: false
    t.string "status", default: "scheduled", null: false
    t.datetime "updated_at", null: false
    t.index ["patient_id", "scheduled_at"], name: "index_appointments_on_patient_id_and_scheduled_at"
    t.index ["patient_id"], name: "index_appointments_on_patient_id"
    t.index ["provider_id", "scheduled_at"], name: "index_appointments_on_provider_id_and_scheduled_at"
    t.index ["provider_id"], name: "index_appointments_on_provider_id"
  end

  create_table "lab_orders", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "order_notes"
    t.text "ordered_tests"
    t.integer "patient_id", null: false
    t.string "priority"
    t.integer "provider_id", null: false
    t.string "status"
    t.datetime "updated_at", null: false
    t.index ["patient_id"], name: "index_lab_orders_on_patient_id"
    t.index ["provider_id"], name: "index_lab_orders_on_provider_id"
  end

  create_table "lab_reports", force: :cascade do |t|
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.integer "lab_order_id", null: false
    t.integer "lab_technician_id", null: false
    t.text "reference_ranges"
    t.text "results"
    t.string "status"
    t.datetime "updated_at", null: false
    t.index ["lab_order_id"], name: "index_lab_reports_on_lab_order_id"
    t.index ["lab_technician_id"], name: "index_lab_reports_on_lab_technician_id"
  end

  create_table "lab_technicians", force: :cascade do |t|
    t.boolean "active"
    t.datetime "created_at", null: false
    t.string "license_number"
    t.string "phone"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_lab_technicians_on_user_id"
  end

  create_table "nurses", force: :cascade do |t|
    t.boolean "active"
    t.datetime "created_at", null: false
    t.string "license_number"
    t.string "phone"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_nurses_on_user_id"
  end

  create_table "patient_profiles", force: :cascade do |t|
    t.text "address"
    t.datetime "created_at", null: false
    t.date "dob"
    t.string "emergency_contact"
    t.string "emergency_phone"
    t.string "full_name"
    t.string "gender"
    t.string "insurance_provider"
    t.string "phone"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_patient_profiles_on_user_id"
  end

  create_table "patients", force: :cascade do |t|
    t.text "address"
    t.datetime "created_at", null: false
    t.date "dob"
    t.string "emergency_contact"
    t.string "emergency_phone"
    t.string "first_name"
    t.string "gender"
    t.string "insurance_provider"
    t.string "last_name"
    t.string "phone"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_patients_on_user_id"
  end

  create_table "providers", force: :cascade do |t|
    t.boolean "active"
    t.datetime "created_at", null: false
    t.string "license_number"
    t.string "phone"
    t.string "provider_type"
    t.string "specialty"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_providers_on_user_id"
  end

  create_table "roles", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "roles_users", id: false, force: :cascade do |t|
    t.integer "role_id", null: false
    t.integer "user_id", null: false
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "current_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.datetime "last_sign_in_at"
    t.string "last_sign_in_ip"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "appointments", "patients"
  add_foreign_key "appointments", "providers"
  add_foreign_key "lab_orders", "patients"
  add_foreign_key "lab_orders", "providers"
  add_foreign_key "lab_reports", "lab_orders"
  add_foreign_key "lab_reports", "lab_technicians"
  add_foreign_key "lab_technicians", "users"
  add_foreign_key "nurses", "users"
  add_foreign_key "patient_profiles", "users"
  add_foreign_key "patients", "users"
  add_foreign_key "providers", "users"
end
