Rails.application.routes.draw do
  get 'static_pages/home'

  root 'static_pages#home'

  get '/auth/:provider/callback', to: 'sessions#create' 

  get 'users/index'

  get '/logout', to: 'sessions#destroy', as: :logout

  get "up" => "rails/health#show", as: :rails_health_check

  get '/:nickname', to: 'users#show'

  resources :tweets, only: [:create, :destroy]

end
