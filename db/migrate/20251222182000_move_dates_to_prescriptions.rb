class MoveDatesToPrescriptions < ActiveRecord::Migration[7.2]
  def change
    # Add dates to prescriptions
    add_column :prescriptions, :start_date, :date
    add_column :prescriptions, :end_date, :date

    # Remove dates from medicines if they exist
    if column_exists?(:medicines, :start_date)
      remove_column :medicines, :start_date, :date
    end
    if column_exists?(:medicines, :end_date)
      remove_column :medicines, :end_date, :date
    end
  end
end
