# frozen_string_literal: true
class RequestMiddleware
  def initialize(app)
    @app = app
  end

  def call(env)
    logger.info "Request initialization"
    request = Rack::Request.new(env)

    logger.info "PATH: #{request.path}"
    logger.info "METHOD: #{request.request_method}"

    logger.info "Request initialization"

    @app.call(env)
  end

  private

  def logger
    @logger ||= ::LoggerUtil.new
  end
end
