class AuthorizationMiddleware
  def initialize(app)
    @app = app
  end

  def call(env)
    return @app.call(env) if public_routes?(env)

    auth_token = extract_token(env)

    raise StandardError, "Invalid Token" if auth_token.blank?

    @app.call(env)
  end

  private

  def public_routes?(env)
    ::Enums::PublicRoutes::ROUTES.include?(
      [
        env["REQUEST_METHOD"],
        env["REQUEST_PATH"]
      ]
    )
  end

  def extract_token(env)
    env["HTTP_AUTHORIZATION"]&.split&.last
  end
end
