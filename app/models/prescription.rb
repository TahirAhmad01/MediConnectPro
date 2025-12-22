class Prescription < ApplicationRecord
  belongs_to :appointment
  belongs_to :patient
  has_many :prescription_medicines, dependent: :destroy
  has_many :medicines, through: :prescription_medicines

  validates :notes, length: { maximum: 5000 }, allow_nil: true
  validates :document_path, length: { maximum: 255 }, allow_nil: true

  # Helper to get the doctor through appointment
  def doctor
    appointment&.doctor
  end
end
