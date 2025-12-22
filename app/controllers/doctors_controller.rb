class DoctorsController < ApplicationController
  load_and_authorize_resource
  before_action :set_doctor, only: %i[show edit update destroy]

  def index
    @doctors = Doctor.includes(:user, :doctor_schedules).order(created_at: :desc)
  end

  def show; end

  def new
    @doctor = Doctor.new
    @doctor.build_user
  end

  def edit; end

  def create
    @doctor = Doctor.new(doctor_params)
    if @doctor.save
      redirect_to @doctor, notice: "Doctor created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @doctor.update(doctor_params)
      redirect_to @doctor, notice: "Doctor updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @doctor.destroy
    redirect_to doctors_path, notice: "Doctor deleted"
  end

  private

  def set_doctor
    @doctor = Doctor.find(params[:id])
  end

  def doctor_params
    params.require(:doctor).permit(:full_name, :specialization, :phone, :chamber, :status,
                                   user_attributes: %i[id email password password_confirmation])
  end
end
