Rails.application.routes.draw do
  devise_for :users
  resources :articles do
    resources :comments, only: [:create, :destroy]
  end
  
  # Rutas de la API (devuelven JSON)
  namespace :api do
    namespace :v1 do
      resources :articles, only: [:index, :show]
    end
  end

  # La página de inicio serán los artículos
  root 'articles#index'

  # Ruta extra para el futuro dashboard
  get '/dashboard', to: 'dashboard#index', as: 'dashboard'
end