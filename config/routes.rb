Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  root "storefront#index"

  get "showcases/:slug", to: "storefront#showcase", as: :showcase
  post "newsletter", to: "storefront#subscribe"
end
