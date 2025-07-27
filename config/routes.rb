Rails.application.routes.draw do
  get "landing/index"
  get "book_purchases/new"
  get "wishlists/new"
  get "users/index"
  get "home/index"
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

    # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
    # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
    # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

    # Defines the root path route ("/")
    # root "posts#index"

    # @author Anshuman Ranjan
    get "/users", to: "users#index", as: :users
    get "/users/:id", to: "users#show", as: :user
    get "/home", to: "home#index", as: "home_path"
    root to: "home#index"

    #####

    # author Yunfeng Wang
    # root to: "landing#index"
    # get "/home", to: "home#index"
    get "/landing", to: "landing#index"
    post "guest_sign_in", to: "guest_sessions#guest_sign_in"


  # author Yunfeng Wang
  # Root path
  # root 'book_information#index'
  # Book info routes
  resources :book_information, controller: "book_information", as: "book_information"
  get "books", to: "book_information#index", as: "books_home"

  # @author Anshuman Ranjan 7/25
  # Search Book Listings (for the homepage search bar)
  get "/book_listings/search", to: "book_listings#search", as: "search_book_listings"
  get "/book_listings/find_book", to: "book_listings#find_book", as: "find_book_for_listing"

  # @author Oliver Shen 7/19/2025
  # Book Listings route
  resources :book_listings do
    post "complete_transaction", on: :member
  end
  resources :transaction_histories, only: [ :index, :show ]

  # @author Anshuman Ranjan 7/25
  # Search Book Listings (for the homepage search bar)
  get "search_book_listings", to: "book_listings#search", as: "search_book_listings"

  # Author Sam Cubberly
  resources :book_purchases, only: [ :new, :index, :create, :destroy ]
  resources :wishlists, only: [ :new, :index, :show, :create, :destroy ]
    get "wishlist_user", to: "wishlists#user"
  # get "wishlist/new/:book_information_id", to: "wishlists#new", as: "new_wishlist_book"
end
