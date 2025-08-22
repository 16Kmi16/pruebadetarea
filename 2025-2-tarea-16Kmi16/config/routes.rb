Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  post "/calendars", to: "calendars#create"
  get "/calendars/:id_calendar", to: "calendars#show"
  get "/calendars", to: "calendars#all"

  get "/users", to: "users#all"
  post "/users", to: "users#create"
  delete "/users/:id_user", to: "users#destroy"
  delete "/users", to: "users#destroy_all"

  post "/events/:id_calendar", to: "events#create"
  delete "/events/:id_event", to: "events#destroy"

  delete "/calendars/:id_calendar", to: "calendars#destroy"
  delete "/calendars", to: "calendars#destroy_all"

  get "/events/:id_calendar", to: "events#por_calendar"
  patch "/events/:id_event", to: "events#update"

  post "/users/:id_user/subscribe/:id_calendar", to: "users#subscribe"

  get "/events/next/:id_calendar", to: "events#next"
  get "/events/next3/:id_user", to: "events#next3"

  # Defines the root path route ("/")
  # root "posts#index"
end
