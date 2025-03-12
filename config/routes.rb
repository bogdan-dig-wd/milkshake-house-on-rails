Rails.application.routes.draw do
  root "milkshakes#index"

  resources :milkshakes, only: [ :index, :new, :create ]
end