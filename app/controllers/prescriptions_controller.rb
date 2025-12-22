class PrescriptionsController < ApplicationController
  before_action :set_prescription, only: %i[show edit update destroy]
  before_action :set_collections, only: %i[new edit create update]
  before_action :authorize_prescription_access, only: %i[show edit update destroy]
  before_action :authorize_prescription_index, only: %i[index]

  def index
    if doctor?
      # Doctors can only see their own prescriptions
      @prescriptions = Prescription.joins(:appointment)
                                   .where(appointments: { doctor_id: current_user.doctor.id })
                                   .order(created_at: :desc)
    elsif admin?
      # Admins can see all prescriptions
      @prescriptions = Prescription.order(created_at: :desc)
    else
      # Patients shouldn't access this route (they use patient/prescriptions)
      redirect_to root_path, alert: "Access denied"
    end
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
    if doctor?
      # Doctors can only see their own appointments
      @appointments = Appointment.includes(:patient, :doctor)
                                 .where(doctor_id: current_user.doctor.id)
                                 .order(created_at: :desc)
      @patients = Patient.joins(:appointments)
                        .where(appointments: { doctor_id: current_user.doctor.id })
                        .distinct
                        .order(:full_name)
    else
      # Admins see all
      @appointments = Appointment.includes(:patient, :doctor).order(created_at: :desc)
      @patients = Patient.order(:full_name)
    end
  end

  def authorize_prescription_access
    # Check if user can access this specific prescription
    if doctor?
      # Doctors can only access their own prescriptions
      unless @prescription.doctor&.id == current_user.doctor&.id
        redirect_to prescriptions_path, alert: "You can only access your own prescriptions"
        return
      end
    elsif patient?
      # Patients can only see their own prescriptions
      unless @prescription.patient_id == current_user.patient&.id
        redirect_to root_path, alert: "You can't access this prescription"
        return
      end
    elsif !admin?
      redirect_to root_path, alert: "Access denied"
    end
  end

  def authorize_prescription_index
    unless doctor? || admin?
      redirect_to root_path, alert: "Access denied"
    end
  end
end
