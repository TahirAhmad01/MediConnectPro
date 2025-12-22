class MoveFrequencyToPrescriptions < ActiveRecord::Migration[7.2]
  def change
    # Add frequency to prescriptions
    add_column :prescriptions, :frequency, :string

    # Remove frequency from medicines if it exists
    if column_exists?(:medicines, :frequency)
      remove_column :medicines, :frequency, :string
    end
  end
end
