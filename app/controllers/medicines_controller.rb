class MedicinesController < ApplicationController
  before_action :set_patient, only: %i[index create]
  before_action :set_medicine, only: %i[show update destroy]

  def index
    medicines = @patient ? @patient.medicines : Medicine.all
    render json: medicines
  end

  def show
    render json: @medicine
  end

  def create
    medicine = (@patient ? @patient.medicines : Medicine).new(medicine_params)
    if medicine.save
      render json: medicine, status: :created
    else
      render json: { errors: medicine.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @medicine.update(medicine_params)
      render json: @medicine
    else
      render json: { errors: @medicine.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @medicine.destroy
    head :no_content
  end

  private

  def set_patient
    @patient = Patient.find(params[:patient_id]) if params[:patient_id]
  end

  def set_medicine
    @medicine = Medicine.find(params[:id])
  end

  def medicine_params
    params.require(:medicine).permit(:patient_id, :name, :dosage, :frequency, :start_date, :end_date)
  end
end
