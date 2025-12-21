class SentryController < ApplicationController
  allow_unauthenticated_access only: %i[test_exception test_message]
  disallow_account_scope only: %i[test_exception test_message]
  def test_exception
    begin
      1 / 0
    rescue ZeroDivisionError => exception
      event_id = defined?(Sentry) ? Sentry.capture_exception(exception) : nil
      if event_id
        render plain: "Sentry captured exception (event id: \\#{event_id})", status: :ok
      else
        render plain: "Sentry not available", status: :service_unavailable
      end
    end
  end

  def test_message
    event_id = defined?(Sentry) ? Sentry.capture_message("test message from clark") : nil
    if event_id
      render plain: "Sentry captured message (event id: \\#{event_id})", status: :ok
    else
      render plain: "Sentry not available", status: :service_unavailable
    end
  end
end
