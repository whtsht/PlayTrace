Rails.application.routes.draw do
  resources :games do
    collection do
      get :dashboard
      get :unplayed
      get :played
      post :auto_fill_from_url
      get :pick_games
      get :pick_unplayed
    end
    member do
      get :edit_play_record
      patch :update_play_record
    end
  end

  # /firebase_sessions
  post "firebase_sessions" => "games#firebase_sessions", as: :firebase_sessions

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "games#unplayed"
end
