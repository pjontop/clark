Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  # Sentry test endpoints (development/staging/test only)
  if Rails.env.development? || Rails.env.staging? || Rails.env.test?
    get "sentry/test_exception", to: "sentry#test_exception"
    get "sentry/test_message", to: "sentry#test_message"
  end

  resource :session, only: %i[ new create destroy ] do
    scope module: :sessions do
      resources :transfers, only: %i[ show update ]
      resource :magic_link, only: %i[ show create ]
      resource :menu, only: %i[ show ]
    end
  end

  resource :signup, only: %i[ new create ] do
    collection do
      scope module: :signups, as: :signup do
        resource :completion, only: %i[ new create ]
      end
    end
  end

  resource :landing, only: %i[ show ]
  root "landings#show"
end
