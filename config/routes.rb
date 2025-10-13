Rails.application.routes.draw do
  # Authentication routes
  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'
  
  # Redirect route
  get '/:short_code', to: 'redirect#show', as: :short_url
  
  # Resources
  resources :links
  
  # Root
  root 'links#index'
end