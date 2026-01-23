Rails.application.routes.draw do
  get "dashboard/index"
  devise_for :users

  # Root path based on role
  authenticated :user do
    root to: "dashboard#index", as: :authenticated_root
  end

  root "pages#home"

  # Dashboard
  get "dashboard", to: "dashboard#index"

  # User management (Admin only)
  resources :users do
    member do
      patch :assign_roles
      patch :soft_delete
      patch :restore
    end
  end

  # Patient profiles
  resources :patient_profiles

  # Appointments
  resources :appointments do
    member do
      patch :check_in
      patch :complete
      patch :no_show
    end
  end

  # Prescriptions
  # resources :prescriptions

  # Lab orders and reports
  resources :lab_orders do
    resources :lab_reports, only: [ :new, :create, :show, :edit, :update ]
  end

  # Medical notes
  # resources :medical_notes

  # Audit logs (Admin only)
  # resources :audit_logs, only: [ :index, :show ]

  # Search
  get "search", to: "search#index"

  # API endpoints (optional for future)
  namespace :api do
    namespace :v1 do
      resources :appointments, only: [ :index, :show, :create, :update ]
      resources :prescriptions, only: [ :index, :show ]
      resources :lab_orders, only: [ :index, :show ]
    end
  end
end
