Rails.application.routes.draw do
  root "products#index"

  # Реєстрація та авторизація
  get "signup", to: "users#new"
  post "signup", to: "users#create"
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  # Товари, категорії та відгуки
  resources :products do
    resources :reviews, only: [:create, :destroy]
  end

  # Корзина
  resource :cart, only: [:show] do
    post "add/:product_id", to: "carts#add", as: :add_to
    patch "update/:product_id", to: "carts#update_quantity", as: :update_quantity
    delete "remove/:product_id", to: "carts#remove", as: :remove_from
  end

  # Замовлення (доставка + оплата)
  resources :orders, only: [:index, :new, :create, :show]

  # Зворотний зв'язок
  resources :feedbacks, only: [:new, :create, :index]
end