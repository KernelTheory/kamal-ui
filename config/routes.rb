Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  root "dashboard#show"

  resource :directory_picker, only: [ :create ]

  resources :projects, only: [ :create, :show ] do
    resources :commands, only: [ :create, :show ]
    resources :containers, only: [ :index ]
    resource :logs, only: [ :show ], controller: :logs do
      post :stream
      post :download
    end
    resource :server_health, only: [ :show ], controller: :server_health do
      post :refresh
    end
    resources :rollbacks, only: [ :index, :create ]
  end

  get "commands/:id" => "commands#redirect_to_project", as: :command
  post "commands/:id/cancel" => "commands#cancel", as: :cancel_command
end
