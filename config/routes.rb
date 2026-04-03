Rails.application.routes.draw do
  root "dashboard#show"

  get "register", to: "registrations#new", as: :register
  post "register", to: "registrations#create"
  get "login", to: "sessions#new", as: :login
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy", as: :logout
  get "terms-of-service", to: "legal_pages#terms", as: :terms_of_service
  get "privacy-policy", to: "legal_pages#privacy", as: :privacy_policy
  resource :account, only: %i[show update destroy]
  resources :passwords, param: :token, only: %i[new create edit update]
  resources :snippets do
    collection do
      get :favorites
    end

    member do
      patch :toggle_favorite
    end
  end
  resources :categories, except: :show
  resources :tags, only: :show
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
