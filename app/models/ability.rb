# frozen_string_literal: true

class Ability
  include CanCan::Ability

  def initialize(user)
    user ||= User.new(role: "patient")

    if user.role == "admin"
      can :manage, :all
    elsif user.role == "doctor"
      if user.doctor&.status == "approved"
        can :access, :doctor_portal
        can :read, Doctor, id: user.doctor&.id
        can :manage, Appointment, doctor_id: user.doctor&.id
        can :manage, Prescription, appointment: { doctor_id: user.doctor&.id }
        can :manage, Medicine
        can :manage, DoctorSchedule, doctor_id: user.doctor&.id
      else
        cannot :access, :doctor_portal
      end
      # Doctors can read doctors listing minimally
      can :read, Doctor
    elsif user.role == "patient"
      can :read, Doctor
      can :create, Appointment
      can :read, Appointment, patient_id: user.patient&.id
      can :manage, Medicine, patient_id: user.patient&.id
      can :read, BloodGroup
    end
  end
end
