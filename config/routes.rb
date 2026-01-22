Rails.application.routes.draw do
  devise_for :users
  root "chats#index"

  resources :chats, only: [:index, :show, :new, :create, :destroy] do
    resources :messages, only: [:create, :destroy]
  end


  get "up" => "rails/health#show", as: :rails_health_check

end
