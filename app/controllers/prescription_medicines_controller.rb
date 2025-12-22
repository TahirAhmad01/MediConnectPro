class PrescriptionMedicinesController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_doctor
  before_action :set_prescription

  def create
    @prescription_medicine = @prescription.prescription_medicines.new(prescription_medicine_params)
    if @prescription_medicine.save
      redirect_to @prescription, notice: "Medicine added to prescription"
    else
      redirect_to @prescription, alert: "Could not add medicine"
    end
  end

  def destroy
    @prescription_medicine = PrescriptionMedicine.find(params[:id])
    prescription = @prescription_medicine.prescription
    @prescription_medicine.destroy
    redirect_to prescription, notice: "Medicine removed from prescription"
  end

  private

  def set_prescription
    @prescription = Prescription.find(params[:prescription_id]) if params[:prescription_id]
  end

  def ensure_doctor
    redirect_to root_path, alert: "Access denied" unless doctor?
  end

  def prescription_medicine_params
    params.require(:prescription_medicine).permit(:medicine_id, :frequency, :start_date, :end_date)
  end
end
