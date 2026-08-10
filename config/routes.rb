Rails.application.routes.draw do
  # Root path
  root "events#index"

  # RESTful routes for events and nested votes endpoint
  resources :events, only: [ :index, :show ] do
    resources :votes, only: [ :create ]
  end

  # Reveal health status on /up
  get "up" => "rails/health#show", as: :rails_health_check
end
