require "devise"

Rails.application.routes.draw do
  devise_for :users, controllers: { registrations: "users/registrations" }

  get "up" => "rails/health#show", as: :rails_health_check
  root "home#index"

  # Patient routes
  get "patient/appointments", to: "patient/appointments#index", as: :patient_appointments
  post "patient/appointments", to: "patient/appointments#create"
  get "patient/appointments/:id", to: "patient/appointments#show", as: :patient_appointment
  get "patient/medicines", to: "patient/medicines#index", as: :patient_medicines
  get "patient/prescriptions", to: "patient/prescriptions#index", as: :patient_prescriptions
  get "patient/prescriptions/:id", to: "patient/prescriptions#show", as: :patient_prescription

  # Doctor routes
  get "doctor/appointments", to: "doctor/appointments#index", as: :doctor_appointments
  patch "doctor/appointments/:id/accept", to: "doctor/appointments#accept", as: :doctor_accept_appointment
  patch "doctor/appointments/:id/reject", to: "doctor/appointments#reject", as: :doctor_reject_appointment
  get "doctor/schedules", to: "doctor/schedules#index", as: :doctor_schedules
  post "doctor/schedules", to: "doctor/schedules#create"
  delete "doctor/schedules/:id", to: "doctor/schedules#destroy", as: :doctor_schedule

  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  resources :users
  resources :blood_groups
  resources :doctors do
    resources :doctor_schedules, only: %i[index create]
  end
  resources :doctor_schedules, only: %i[show update destroy]
  resources :patients do
    resources :medicines, only: %i[index create]
    resources :appointments, only: %i[index create]
  end
  resources :appointments, only: %i[index show update destroy]
  resources :medicines, only: %i[index show new create edit update destroy]
  resources :prescriptions do
    resources :prescription_medicines, only: %i[create destroy]
  end
end
