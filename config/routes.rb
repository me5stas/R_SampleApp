# config/routes.rb
Rails.application.routes.draw do
  root 'static_pages#home'

  get 'users/index'
  
  resources :tweets, only: [:create, :destroy]

  get '/logout', to: 'sessions#destroy', as: :logout

  get "up" => "rails/health#show", as: :rails_health_check

  get '/:nickname', to: 'users#show'
end
