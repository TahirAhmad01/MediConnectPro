class DoctorSchedulesController < ApplicationController
  before_action :set_doctor, only: %i[index create]
  before_action :set_schedule, only: %i[show update destroy]

  def index
    schedules = @doctor ? @doctor.doctor_schedules : DoctorSchedule.all
    render json: schedules
  end

  def show
    render json: @schedule
  end

  def create
    schedule = (@doctor ? @doctor.doctor_schedules : DoctorSchedule).new(schedule_params)
    if schedule.save
      render json: schedule, status: :created
    else
      render json: { errors: schedule.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @schedule.update(schedule_params)
      render json: @schedule
    else
      render json: { errors: @schedule.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @schedule.destroy
    head :no_content
  end

  private

  def set_doctor
    @doctor = Doctor.find(params[:doctor_id]) if params[:doctor_id]
  end

  def set_schedule
    @schedule = DoctorSchedule.find(params[:id])
  end

  def schedule_params
    params.require(:doctor_schedule).permit(:doctor_id, :day_of_week, :start_time, :end_time, :max_patients)
  end
end
