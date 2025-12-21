class Patient::MedicinesController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_patient
  before_action :set_patient

  def index
    @medicines = @patient.medicines.order(created_at: :desc)
  end

  private

  def ensure_patient
    redirect_to root_path, alert: "Access denied" unless patient?
  end

  def set_patient
    @patient = current_user.patient || current_user.create_patient(full_name: current_user.email)
  end
end
