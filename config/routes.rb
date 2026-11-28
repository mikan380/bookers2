Rails.application.routes.draw do
  # トップ画面
  root to: 'homes#top'
  get 'home/about' => 'homes#about', as: 'about'

  # ユーザー新規登録・詳細・編集用ルーティング
  get 'users/sign_up' => 'users#new', as: 'new_user'
  post 'users' => 'users#create'
  resources :users, only: [:show, :edit, :update, :index]

  resource :session

  # 投稿（本）のルーティング
  resources :books

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end