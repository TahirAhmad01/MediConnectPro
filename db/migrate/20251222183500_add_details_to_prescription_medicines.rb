class AddDetailsToPrescriptionMedicines < ActiveRecord::Migration[7.2]
  def change
    add_column :prescription_medicines, :frequency, :string
    add_column :prescription_medicines, :start_date, :date
    add_column :prescription_medicines, :end_date, :date
    add_index :prescription_medicines, :frequency
  end
end
