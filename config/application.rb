require_relative "boot"

require "rails/all"

require_relative "../app/middlewares/map_error_middleware"
require_relative "../app/middlewares/request_middleware"
require_relative "../app/middlewares/authorization_middleware"

Bundler.require(*Rails.groups)

module RailsApiStarterKit
  class Application < Rails::Application
    config.load_defaults 8.1

    config.api_only = true

    config.middleware.insert_before ActionDispatch::ShowExceptions, MapErrorMiddleware
    config.middleware.use RequestMiddleware
    config.middleware.use AuthorizationMiddleware
    config.middleware.use Rack::Attack
  end
end