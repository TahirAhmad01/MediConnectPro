class DoctorSchedule < ApplicationRecord
  belongs_to :doctor

  has_many :appointments, foreign_key: :schedule_id, dependent: :nullify

  validates :day_of_week, presence: true, length: { maximum: 20 }
  validates :start_time, presence: true
  validates :end_time, presence: true
  validates :max_patients, numericality: { only_integer: true, greater_than: 0 }
end
