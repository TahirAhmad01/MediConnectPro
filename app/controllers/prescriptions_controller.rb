class PrescriptionsController < ApplicationController
  before_action :set_prescription, only: %i[show edit update destroy]
  before_action :set_collections, only: %i[new edit create update]
  before_action :authorize_prescription_access, only: %i[show]

  def index
    @prescriptions = Prescription.order(created_at: :desc)
  end

  def show; end

  def new
    @prescription = Prescription.new
  end

  def edit; end

  def create
    @prescription = Prescription.new(prescription_params)
    if @prescription.save
      redirect_to @prescription, notice: "Prescription created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @prescription.update(prescription_params)
      redirect_to @prescription, notice: "Prescription updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @prescription.destroy
    redirect_to prescriptions_path, notice: "Prescription deleted"
  end

  private

  def set_prescription
    @prescription = Prescription.find(params[:id])
  end

  def prescription_params
    params.require(:prescription).permit(:appointment_id, :patient_id, :notes, :document_path)
  end

  def set_collections
    @appointments = Appointment.includes(:patient, :doctor).order(created_at: :desc)
    @patients = Patient.order(:full_name)
  end

  def authorize_prescription_access
    # Allow doctors/admins full access, patients can only see their own prescription
    unless doctor? || admin? || (patient? && @prescription.patient_id == current_user.patient&.id)
      redirect_to root_path, alert: "You can't access this page"
    end
  end
end
