class Doctor::SchedulesController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_doctor
  before_action :set_doctor
  before_action :authorize_doctor_portal
  before_action :set_schedule, only: %i[destroy]

  def index
    @schedules = @doctor.doctor_schedules.order(:day_of_week)
    @schedule = @doctor.doctor_schedules.new
  end

  def create
    @schedule = @doctor.doctor_schedules.new(schedule_params)
    if @schedule.save
      redirect_to doctor_schedules_path, notice: "Schedule added"
    else
      @schedules = @doctor.doctor_schedules.order(:day_of_week)
      render :index, status: :unprocessable_entity
    end
  end

  def destroy
    @schedule.destroy
    redirect_to doctor_schedules_path, notice: "Schedule removed"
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

  def schedule_params
    params.require(:doctor_schedule).permit(:day_of_week, :start_time, :end_time, :max_patients)
  end

  def set_schedule
    @schedule = @doctor.doctor_schedules.find(params[:id])
  end
end
