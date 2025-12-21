class Doctor < ApplicationRecord
  belongs_to :user

  has_many :doctor_schedules, dependent: :destroy
  has_many :appointments, dependent: :destroy
  has_many :patients, through: :appointments
  has_many :prescriptions, through: :appointments

  validates :full_name, presence: true, length: { maximum: 120 }
  validates :status, inclusion: { in: %w[pending approved rejected] }
end
