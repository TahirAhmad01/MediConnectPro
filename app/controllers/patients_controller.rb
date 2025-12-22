class PatientsController < ApplicationController
  before_action :set_patient, only: %i[show edit update destroy]
  before_action :block_manual_creation, only: %i[new create]
  before_action :set_blood_groups, only: %i[edit update]

  def index
    @patients = Patient.includes(:blood_group).order(created_at: :desc)
  end

  def show; end

  def new
    redirect_to root_path, alert: "Patients are created from registration"
  end

  def edit; end

  def create
    redirect_to root_path, alert: "Patients are created from registration"
  end

  def update
    if @patient.update(patient_params)
      redirect_to @patient, notice: "Patient updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @patient.destroy
    redirect_to patients_path, notice: "Patient deleted"
  end

  private

  def set_patient
    @patient = Patient.find(params[:id])
  end

  def patient_params
    params.require(:patient).permit(:user_id, :blood_group_id, :full_name, :age, :gender, :phone, :address)
  end

  def block_manual_creation
    redirect_to root_path, alert: "Patients are created from registration"
  end

  def set_blood_groups
    @blood_groups = BloodGroup.order(:name)
  end
end
