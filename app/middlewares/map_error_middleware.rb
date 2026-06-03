class MapErrorMiddleware
  def initialize(app)
    @app = app
  end

  def call(env) # rubocop:disable Metrics/AbcSize
    @app.call(env)
  rescue ActiveRecord::RecordNotFound => e
    logger.warn(e.message)

    render_error(
      404,
      Enums::ErrorCodes::User::NOT_FOUND,
      "Resource not found"
    )
  rescue ActiveRecord::ActiveRecordError => e
    logger.error(e.message)

    render_error(
      500,
      Enums::ErrorCodes::Server::INTERNAL_ERROR,
      "Database error"
    )
  rescue BaseError => e
    logger.warn(e.message)

    render_error(
      e.status,
      e.code,
      e.message
    )
  rescue StandardError => e
    logger.error(e.full_message)

    render_error(
      500,
      Enums::ErrorCodes::Server::INTERNAL_ERROR,
      "Internal server error"
    )
  end

  def render_error(status, code, message)
    [
      status,
      Enums::ContentTypes::JSON.dup,
      [
        {
          code: code,
          message: message
        }.to_json
      ]
    ]
  end

  def logger
    @logger ||= ::LoggerUtil.new
  end
end
