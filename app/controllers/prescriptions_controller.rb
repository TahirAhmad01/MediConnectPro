class PrescriptionsController < ApplicationController
  before_action :set_prescription, only: %i[show update destroy]

  def index
    render json: Prescription.all
  end

  def show
    render json: @prescription
  end

  def create
    prescription = Prescription.new(prescription_params)
    if prescription.save
      render json: prescription, status: :created
    else
      render json: { errors: prescription.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @prescription.update(prescription_params)
      render json: @prescription
    else
      render json: { errors: @prescription.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @prescription.destroy
    head :no_content
  end

  private

  def set_prescription
    @prescription = Prescription.find(params[:id])
  end

  def prescription_params
    params.require(:prescription).permit(:appointment_id, :patient_id, :notes, :document_path)
  end
end
