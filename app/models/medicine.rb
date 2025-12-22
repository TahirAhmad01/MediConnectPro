class Medicine < ApplicationRecord
  has_many :prescription_medicines, dependent: :destroy
  has_many :prescriptions, through: :prescription_medicines

  validates :name, presence: true
  validates :dosage, presence: true
  validates :frequency, presence: true
end
