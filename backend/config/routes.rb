Rails.application.routes.draw do
    resources :pokemons, only: [:index, :show, :create, :update, :destroy]
    resources :abilities, only: [:index, :show, :create, :update, :destroy]
    resources :elements, only: [:index, :show, :create, :update, :destroy]
end