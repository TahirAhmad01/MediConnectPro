class Prescription < ApplicationRecord
  belongs_to :appointment
  belongs_to :patient

  validates :notes, length: { maximum: 5000 }, allow_nil: true
  validates :document_path, length: { maximum: 255 }, allow_nil: true
end
