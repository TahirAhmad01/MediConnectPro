class AppointmentsController < ApplicationController
  before_action :set_patient, only: %i[index new create]
  before_action :set_appointment, only: %i[show edit update destroy]

  def index
    @appointments = @patient ? @patient.appointments : Appointment.all
  end

  def show; end

  def new
    @appointment = (@patient ? @patient.appointments : Appointment).new
  end

  def edit; end

  def create
    @appointment = (@patient ? @patient.appointments : Appointment).new(appointment_params)
    if @appointment.save
      redirect_to @appointment, notice: "Appointment created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @appointment.update(appointment_params)
      redirect_to @appointment, notice: "Appointment updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @appointment.destroy
    redirect_to appointments_path, notice: "Appointment deleted"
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
