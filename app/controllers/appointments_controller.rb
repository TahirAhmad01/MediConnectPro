class AppointmentsController < ApplicationController
  before_action :set_patient, only: %i[index create]
  before_action :set_appointment, only: %i[show update destroy]

  def index
    appointments = @patient ? @patient.appointments : Appointment.all
    render json: appointments
  end

  def show
    render json: @appointment
  end

  def create
    appointment = (@patient ? @patient.appointments : Appointment).new(appointment_params)
    if appointment.save
      render json: appointment, status: :created
    else
      render json: { errors: appointment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @appointment.update(appointment_params)
      render json: @appointment
    else
      render json: { errors: @appointment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @appointment.destroy
    head :no_content
  end

  private

  def set_patient
    @patient = Patient.find(params[:patient_id]) if params[:patient_id]
  end

  def set_appointment
    @appointment = Appointment.find(params[:id])
  end

  def appointment_params
    params.require(:appointment).permit(:doctor_id, :patient_id, :schedule_id, :appointment_date, :status)
  end
end
