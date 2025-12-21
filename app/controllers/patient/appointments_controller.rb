class Patient::AppointmentsController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_patient
  before_action :set_patient

  def index
    @appointments = @patient.appointments.includes(:doctor).order(appointment_date: :desc)
  end

  def show
    @appointment = @patient.appointments.find(params[:id])
  end

  def create
    @appointment = @patient.appointments.new(appointment_params)
    @appointment.status = "pending"
    
    if @appointment.save
      redirect_to patient_appointments_path, notice: "Appointment requested successfully"
    else
      redirect_to doctors_path, alert: "Could not create appointment"
    end
  end

  private

  def ensure_patient
    redirect_to root_path, alert: "Access denied" unless patient?
  end

  def set_patient
    @patient = current_user.patient || current_user.create_patient(full_name: current_user.email)
  end

  def appointment_params
    params.require(:appointment).permit(:doctor_id, :appointment_date, :schedule_id)
  end
end
