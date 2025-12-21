class CreateCoreTables < ActiveRecord::Migration[7.2]
  def change
    create_table :users do |t|
      t.string :email, null: false, limit: 100
      t.string :password_digest, null: false
      t.string :role, null: false, default: "patient"
      t.timestamps
    end
    add_index :users, :email, unique: true
    add_index :users, :role

    create_table :blood_groups do |t|
      t.string :name, null: false, limit: 3
      t.timestamps
    end
    add_index :blood_groups, :name, unique: true

    create_table :doctors do |t|
      t.references :user, null: false, foreign_key: true
      t.string :full_name, null: false, limit: 120
      t.string :specialization, limit: 120
      t.string :phone, limit: 20
      t.string :chamber, limit: 256
      t.string :status, null: false, default: "pending"
      t.timestamps
    end

    create_table :patients do |t|
      t.references :user, null: false, foreign_key: true
      t.references :blood_group, foreign_key: true
      t.string :full_name, null: false, limit: 128
      t.integer :age
      t.string :gender, limit: 20
      t.string :phone, limit: 20
      t.string :address, limit: 256
      t.timestamps
    end
    add_index :patients, :gender

    create_table :doctor_schedules do |t|
      t.references :doctor, null: false, foreign_key: true
      t.string :day_of_week, null: false, limit: 20
      t.time :start_time, null: false
      t.time :end_time, null: false
      t.integer :max_patients, null: false
      t.timestamps
    end
    add_index :doctor_schedules, [:doctor_id, :day_of_week]

    create_table :appointments do |t|
      t.references :doctor, null: false, foreign_key: true
      t.references :patient, null: false, foreign_key: true
      t.references :schedule, foreign_key: { to_table: :doctor_schedules }
      t.date :appointment_date, null: false
      t.string :status, null: false, default: "pending"
      t.timestamps
    end
    add_index :appointments, :appointment_date

    create_table :prescriptions do |t|
      t.references :appointment, null: false, foreign_key: true
      t.references :patient, null: false, foreign_key: true
      t.text :notes
      t.string :document_path, limit: 255
      t.timestamps
    end

    create_table :medicines do |t|
      t.references :patient, null: false, foreign_key: true
      t.string :name, null: false
      t.string :dosage
      t.string :frequency
      t.date :start_date
      t.date :end_date
      t.timestamps
    end
  end
end
