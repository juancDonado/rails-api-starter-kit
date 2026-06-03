# frozen_string_literal: true

class UnauthorizedError < BaseError
  def initialize(
    message = "Unauthorized"
  )
    super(
      message,
      status: 401,
      code: Enums::ErrorCodes::Auth::INVALID_TOKEN
    )
  end
end
