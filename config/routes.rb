Rails.application.routes.draw do
  resources :fishes, only: [:index, :create, :update] do
    collection { get :updated_today }
  end
end

