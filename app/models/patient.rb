class Patient < ApplicationRecord
  belongs_to :user
  belongs_to :blood_group, optional: true

  has_many :appointments, dependent: :destroy
  has_many :doctors, through: :appointments
  has_many :prescriptions, dependent: :destroy
  has_many :medicines, dependent: :destroy

  validates :full_name, presence: true, length: { maximum: 128 }
end
