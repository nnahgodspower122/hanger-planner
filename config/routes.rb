Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  root "hangars#index"

  resources :hangars, only: [ :index, :show ] do
    member do
      get :export
    end
  end

  resources :aircraft, except: [ :show ]
  resources :hangar_positions, only: [ :update ]
end
