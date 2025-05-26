Rails.application.routes.draw do
  root "components#index"

  get "components", to: "components#index"
  get "components/buttons", to: "components#buttons"
  get "components/cards", to: "components#cards"
  get "components/forms", to: "components#forms"
  get "components/navigation", to: "components#navigation"
  get "components/feedback", to: "components#feedback"
  get "components/data_display", to: "components#data_display"
  get "components/layout", to: "components#layout"

  # Reactive examples routes
  get "reactive", to: "reactive_examples#index"
  get "reactive/htmx", to: "reactive_examples#htmx"
  get "reactive/turbo", to: "reactive_examples#turbo"
  get "reactive/stimulus", to: "reactive_examples#stimulus"

  # API endpoints for reactive examples
  get "api/htmx/load_content", to: "reactive_examples#htmx_load_content"
  post "api/htmx/form_submit", to: "reactive_examples#htmx_form_submit"
  get "api/htmx/search", to: "reactive_examples#htmx_search"
  get "api/turbo/frame_content", to: "reactive_examples#turbo_frame_content"
  post "api/turbo/stream_update", to: "reactive_examples#turbo_stream_update"

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
