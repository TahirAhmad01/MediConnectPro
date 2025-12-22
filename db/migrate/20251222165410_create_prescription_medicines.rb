class CreatePrescriptionMedicines < ActiveRecord::Migration[7.2]
  def change
    # Remove patient_id from medicines (make it independent)
    remove_foreign_key :medicines, :patients
    remove_column :medicines, :patient_id

    # Create join table for prescriptions and medicines
    create_table :prescription_medicines do |t|
      t.references :prescription, null: false, foreign_key: true
      t.references :medicine, null: false, foreign_key: true

      t.timestamps
    end
    add_index :prescription_medicines, [:prescription_id, :medicine_id], unique: true
  end
end
