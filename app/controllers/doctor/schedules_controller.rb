class Doctor::SchedulesController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_doctor
  before_action :set_doctor

  def index
    @schedules = @doctor.doctor_schedules.order(:day_of_week)
  end

  private

  def ensure_doctor
    redirect_to root_path, alert: "Access denied" unless doctor?
  end

  def set_doctor
    @doctor = current_user.doctor || current_user.create_doctor(full_name: current_user.email)
  end
end
