class PrescriptionMedicine < ApplicationRecord
  belongs_to :prescription
  belongs_to :medicine

  validates :prescription_id, :medicine_id, presence: true
  validates :medicine_id, uniqueness: { scope: :prescription_id }

  FREQUENCY_OPTIONS = [
    ["Once a day", "once_daily"],
    ["Twice a day", "twice_daily"],
    ["Three times a day", "three_times_daily"]
  ].freeze

  validates :frequency, inclusion: { in: FREQUENCY_OPTIONS.map { |(_, v)| v } }, allow_nil: true
  validate :end_after_start

  private

  def end_after_start
    return if start_date.blank? || end_date.blank?
    errors.add(:end_date, "must be on or after start date") if end_date < start_date
  end
end
