class Appointment < ApplicationRecord
  belongs_to :doctor
  belongs_to :patient
  belongs_to :schedule, class_name: "DoctorSchedule", optional: true

  has_many :prescriptions, dependent: :destroy

  STATUSES = %w[pending confirmed completed canceled].freeze

  validates :appointment_date, presence: true
  validates :status, inclusion: { in: STATUSES }
end
