class PrescriptionMedicinesController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_doctor
  before_action :set_prescription
  before_action :verify_doctor_owns_prescription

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
    
    # Verify doctor owns this prescription before deleting
    unless prescription.doctor&.id == current_user.doctor&.id
      redirect_to prescriptions_path, alert: "Access denied"
      return
    end
    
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

  def verify_doctor_owns_prescription
    unless @prescription.doctor&.id == current_user.doctor&.id
      redirect_to prescriptions_path, alert: "You can only modify your own prescriptions"
    end
  end

  def prescription_medicine_params
    params.require(:prescription_medicine).permit(:medicine_id, :frequency, :start_date, :end_date)
  end
end
