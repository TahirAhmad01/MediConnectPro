class MedicinesController < ApplicationController
  before_action :set_patient, only: %i[index new create]
  before_action :set_medicine, only: %i[show edit update destroy]

  def index
    @medicines = @patient ? @patient.medicines : Medicine.all
  end

  def show; end

  def new
    @medicine = (@patient ? @patient.medicines : Medicine).new
  end

  def edit; end

  def create
    @medicine = (@patient ? @patient.medicines : Medicine).new(medicine_params)
    if @medicine.save
      if params[:from_prescription]
        redirect_to prescription_path(params[:from_prescription]), notice: "Medicine added"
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
    @medicine.destroy
    redirect_to medicines_path, notice: "Medicine deleted"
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
