# config/routes.rb
Rails.application.routes.draw do
  root "events#index"

  get    "/login",  to: "sessions#new",     as: "login"
  post   "/login",  to: "sessions#create"
  get "/logout", to: "sessions#destroy", as: "logout"

  get  "/signup", to: "users#new",    as: "signup"
  post "/signup", to: "users#create"
  get  "/profile/:id", to: "users#show", as: "user"

  resources :events do
    resources :registrations, only: [:create, :destroy]
    resources :comments, only: [:create, :destroy]
  end

  resources :categories
end
