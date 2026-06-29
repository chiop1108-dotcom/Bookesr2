Rails.application.routes.draw do
  resources :books

  # ユーザー登録（サインアップ）のためのルーティングを追加
  resources :users, path_names: { new: 'sign_up' }
 
  # ユーザー標準認証機能
  resource :session
  resources :passwords, param: :token
  
  # homesコントローラー
  root to: "homes#top"
  get "home/about", to: "homes#about", as: "about"

# Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker


  # Defines the root path route ("/")
  # root "posts#index"
end
