class BloodGroup < ApplicationRecord
  has_many :patients, dependent: :nullify

  validates :name, presence: true, uniqueness: true, length: { maximum: 3 }
end
