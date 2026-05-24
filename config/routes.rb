Rails.application.routes.draw do
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api, defaults: { format: :json } do
    namespace :v1 do
      resources :users, only: [ :index, :show, :create, :update, :destroy ] do
        member do
          patch :update_role
        end
      end
      resources :tickets, only: [ :index, :show, :create, :update, :destroy ]
      resources :news_items, only: [ :index, :show, :create, :update, :destroy ]
      resources :fundraisers, only: [ :index, :show, :create, :update, :destroy ]
    end
  end

  root to: ->(env) {
    [ 200, { 'Content-Type' => 'application/json' }, [ { status: 'online', engine: 'Peremoga Backend', version: 'v1' }.to_json ] ]
  }
  # Defines the root path route ("/")
  # root "posts#index"
end
