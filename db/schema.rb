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

ActiveRecord::Schema[7.2].define(version: 2025_12_22_183500) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "appointments", force: :cascade do |t|
    t.bigint "doctor_id", null: false
    t.bigint "patient_id", null: false
    t.bigint "schedule_id"
    t.date "appointment_date", null: false
    t.string "status", default: "pending", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["appointment_date"], name: "index_appointments_on_appointment_date"
    t.index ["doctor_id"], name: "index_appointments_on_doctor_id"
    t.index ["patient_id"], name: "index_appointments_on_patient_id"
    t.index ["schedule_id"], name: "index_appointments_on_schedule_id"
  end

  create_table "blood_groups", force: :cascade do |t|
    t.string "name", limit: 3, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_blood_groups_on_name", unique: true
  end

  create_table "doctor_schedules", force: :cascade do |t|
    t.bigint "doctor_id", null: false
    t.string "day_of_week", limit: 20, null: false
    t.time "start_time", null: false
    t.time "end_time", null: false
    t.integer "max_patients", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["doctor_id", "day_of_week"], name: "index_doctor_schedules_on_doctor_id_and_day_of_week"
    t.index ["doctor_id"], name: "index_doctor_schedules_on_doctor_id"
  end

  create_table "doctors", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "full_name", limit: 120, null: false
    t.string "specialization", limit: 120
    t.string "phone", limit: 20
    t.string "chamber", limit: 256
    t.string "status", default: "pending", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_doctors_on_user_id"
  end

  create_table "medicines", force: :cascade do |t|
    t.string "name", null: false
    t.string "dosage"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "patients", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "blood_group_id"
    t.string "full_name", limit: 128, null: false
    t.integer "age"
    t.string "gender", limit: 20
    t.string "phone", limit: 20
    t.string "address", limit: 256
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["blood_group_id"], name: "index_patients_on_blood_group_id"
    t.index ["gender"], name: "index_patients_on_gender"
    t.index ["user_id"], name: "index_patients_on_user_id"
  end

  create_table "prescription_medicines", force: :cascade do |t|
    t.bigint "prescription_id", null: false
    t.bigint "medicine_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "frequency"
    t.date "start_date"
    t.date "end_date"
    t.index ["frequency"], name: "index_prescription_medicines_on_frequency"
    t.index ["medicine_id"], name: "index_prescription_medicines_on_medicine_id"
    t.index ["prescription_id", "medicine_id"], name: "idx_on_prescription_id_medicine_id_6df436218d", unique: true
    t.index ["prescription_id"], name: "index_prescription_medicines_on_prescription_id"
  end

  create_table "prescriptions", force: :cascade do |t|
    t.bigint "appointment_id", null: false
    t.bigint "patient_id", null: false
    t.text "notes"
    t.string "document_path", limit: 255
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "frequency"
    t.date "start_date"
    t.date "end_date"
    t.index ["appointment_id"], name: "index_prescriptions_on_appointment_id"
    t.index ["patient_id"], name: "index_prescriptions_on_patient_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", limit: 100, null: false
    t.string "encrypted_password", default: "", null: false
    t.string "role", default: "patient", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["role"], name: "index_users_on_role"
  end

  add_foreign_key "appointments", "doctor_schedules", column: "schedule_id"
  add_foreign_key "appointments", "doctors"
  add_foreign_key "appointments", "patients"
  add_foreign_key "doctor_schedules", "doctors"
  add_foreign_key "doctors", "users"
  add_foreign_key "patients", "blood_groups"
  add_foreign_key "patients", "users"
  add_foreign_key "prescription_medicines", "medicines"
  add_foreign_key "prescription_medicines", "prescriptions"
  add_foreign_key "prescriptions", "appointments"
  add_foreign_key "prescriptions", "patients"
end
