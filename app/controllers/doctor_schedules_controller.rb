class DoctorSchedulesController < ApplicationController
  before_action :set_doctor, only: %i[index new create]
  before_action :set_schedule, only: %i[show edit update destroy]

  def index
    @doctor_schedules = @doctor ? @doctor.doctor_schedules : DoctorSchedule.all

    respond_to do |format|
      format.html
      format.json do
        render json: @doctor_schedules.as_json(only: %i[id day_of_week start_time end_time max_patients])
      end
    end
  end

  def show; end

  def new
    @schedule = (@doctor ? @doctor.doctor_schedules : DoctorSchedule).new
  end

  def edit; end

  def create
    @schedule = (@doctor ? @doctor.doctor_schedules : DoctorSchedule).new(schedule_params)
    if @schedule.save
      redirect_to @schedule, notice: "Schedule created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @schedule.update(schedule_params)
      redirect_to @schedule, notice: "Schedule updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @schedule.destroy
    redirect_to doctor_schedules_path, notice: "Schedule deleted"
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
