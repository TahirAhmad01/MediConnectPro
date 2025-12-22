class MedicinesController < ApplicationController
  before_action :set_patient, only: %i[index new create]
  before_action :set_medicine, only: %i[show edit update destroy]

  def index
    @medicines = Medicine.order(:name)
  end

  def show; end

  def new
    @medicine = Medicine.new
  end

  def edit; end

  def create
    @medicine = Medicine.new(medicine_params)
    if @medicine.save
      from_prescription = params.dig(:medicine, :from_prescription)
      if from_prescription.present?
        redirect_to prescription_path(from_prescription), notice: "Medicine created and added"
      else
        redirect_to @medicine, notice: "Medicine created"
      end
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @medicine.update(medicine_params)
      redirect_to @medicine, notice: "Medicine updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    prescription_id = params[:from_prescription]
    @medicine.destroy
    if prescription_id.present?
      redirect_to prescription_path(prescription_id), notice: "Medicine deleted"
    else
      redirect_to medicines_path, notice: "Medicine deleted"
    end
  end

  private

  def set_patient
    @patient = Patient.find(params[:patient_id]) if params[:patient_id]
  end

  def set_medicine
    @medicine = Medicine.find(params[:id])
  end

  def medicine_params
    params.require(:medicine).permit(:name, :dosage, :frequency, :start_date, :end_date)
  end
end
