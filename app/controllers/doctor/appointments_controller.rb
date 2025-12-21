class Doctor::AppointmentsController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_doctor
  before_action :set_doctor
  before_action :authorize_doctor_portal

  def index
    @appointments = @doctor.appointments.includes(:patient).order(appointment_date: :desc)
  end

  def accept
    @appointment = @doctor.appointments.find(params[:id])
    if @appointment.update(status: "confirmed")
      redirect_to doctor_appointments_path, notice: "Appointment confirmed"
    else
      redirect_to doctor_appointments_path, alert: "Could not confirm appointment"
    end
  end

  def reject
    @appointment = @doctor.appointments.find(params[:id])
    if @appointment.update(status: "canceled")
      redirect_to doctor_appointments_path, notice: "Appointment canceled"
    else
      redirect_to doctor_appointments_path, alert: "Could not cancel appointment"
    end
  end

  private

  def ensure_doctor
    redirect_to root_path, alert: "Access denied" unless doctor?
  end

  def set_doctor
    @doctor = current_user.doctor || current_user.create_doctor(full_name: current_user.email)
  end

  def authorize_doctor_portal
    authorize! :access, :doctor_portal
    if @doctor.status != "approved"
      redirect_to root_path, alert: "Your account is not approved yet"
    end
  end
end
