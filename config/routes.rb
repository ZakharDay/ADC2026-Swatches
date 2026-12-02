Rails.application.routes.draw do
  get "invites/update"
  namespace :api, format: "json" do
    namespace :v1 do
      get "welcome/index"
      get "welcome/colors"
      get "welcome/about"
    end
  end

  namespace :admin do
    resources :subscriptions, only: :index
    root "home#index"
  end

  devise_for :users

  devise_scope :user do
    get "users/edit", to: "devise/registrations#edit", as: :edit_user_registration
    put "users", to: "devise/registrations#update"
  end

  get "profile", to: "profile#show", as: :profile
  get "profile/edit", to: "profile#edit", as: :edit_profile
  put "profile", to: "profile#update"

  get "invites", to: "invites#index", as: :invites
  get "invites/:token", to: "invites#use", as: :use_invite
  post "invites/create_user", to: "invites#create_user", as: :create_user
  patch "invites/:id", to: "invites#update", as: :invite

  resources :subscriptions, only: :create
  resources :projects
  resources :swatches
  resources :fills
  resources :colors

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  get "welcome/about"
  root "welcome#index"
end
