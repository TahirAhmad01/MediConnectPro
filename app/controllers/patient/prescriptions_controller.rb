class Patient::PrescriptionsController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_patient
  before_action :set_prescription, only: %i[show]

  def index
    @prescriptions = current_user.patient.prescriptions
  end

  def show
    unless @prescription.patient_id == current_user.patient&.id
      redirect_to patient_prescriptions_path, alert: "You can't access this prescription"
    end
  end

  private

  def ensure_patient
    unless current_user.patient
      redirect_to root_path, alert: "You don't have access to this page"
    end
  end

  def set_prescription
    @prescription = Prescription.find(params[:id])
  end
end
