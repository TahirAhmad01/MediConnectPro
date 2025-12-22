class PrescriptionMedicine < ApplicationRecord
  belongs_to :prescription
  belongs_to :medicine

  validates :prescription_id, :medicine_id, presence: true
  validates :medicine_id, uniqueness: { scope: :prescription_id }
end
