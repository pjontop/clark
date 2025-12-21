Sentry.init do |config|
  config.dsn = 'https://751417ec16206c4ab4471b24cfa46cbc@o4510530702802944.ingest.us.sentry.io/4510530707783680'
  config.breadcrumbs_logger = [:active_support_logger, :http_logger]

  # Add data like request headers and IP for users,
  # see https://docs.sentry.io/platforms/ruby/data-management/data-collected/ for more info
  config.send_default_pii = true
end