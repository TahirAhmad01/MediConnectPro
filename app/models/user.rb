class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable

  has_one :doctor, dependent: :destroy
  has_one :patient, dependent: :destroy

  VALID_ROLES = %w[admin doctor patient].freeze

  validates :email, presence: true, uniqueness: true, length: { maximum: 100 }
  validates :role, presence: true, inclusion: { in: VALID_ROLES }

  before_validation :set_default_role, on: :create

  private

  def set_default_role
    self.role ||= "patient"
  end
end
