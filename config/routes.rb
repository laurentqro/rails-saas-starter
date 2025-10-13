Rails.application.routes.draw do
  # Authentication
  resource :session, only: [:new, :destroy]
  resources :magic_links, only: [:create]
  get "auth/verify/:token", to: "magic_links#verify", as: :verify_magic_link

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Root
  root "sessions#new"
end
