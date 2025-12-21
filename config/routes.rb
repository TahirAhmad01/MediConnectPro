require "devise"

Rails.application.routes.draw do
  devise_for :users

  get "up" => "rails/health#show", as: :rails_health_check
  root "home#index"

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
  resources :medicines, only: %i[index show update destroy]
  resources :prescriptions
  resources :medicines, only: %i[show update destroy]
end
