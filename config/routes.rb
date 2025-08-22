Rails.application.routes.draw do
  get "home/index"
  resources :loans
  resources :people
  resources :books
  root "home#index"

end
