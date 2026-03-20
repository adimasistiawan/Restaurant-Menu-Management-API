Rails.application.routes.draw do
  resources :restaurants do
    resources :menu_items, only: [:index, :create]
  end

  resources :menu_items, only: [:update, :destroy]
end