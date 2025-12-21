class ApplicationController < ActionController::Base
  include Authentication
  include Authorization
  include BlockSearchEngineIndexing
  include CurrentRequest, CurrentTimezone, SetPlatform
  include RequestForgeryProtection
  include TurboFlash, ViewTransitions
  include RoutingHeaders

  before_action :set_sentry_context

  etag { "v1" }
  stale_when_importmap_changes
  allow_browser versions: :modern

  private
    def set_sentry_context
      return unless defined?(Sentry)

      if Current.identity.present?
        Sentry.set_user(id: Current.identity.id, email: Current.identity.email_address)
      end

      if Current.account.present?
        Sentry.set_context(:account, {
          id: Current.account.id,
          external_account_id: Current.account.external_account_id,
          name: Current.account.name
        })
      end

      Sentry.set_tags(environment: Rails.env)
      Sentry.set_extras(request_id: request.request_id, ip_address: request.remote_ip, user_agent: request.user_agent)
    end
end
