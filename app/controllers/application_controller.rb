class ApplicationController < ActionController::API
  include ApiResponse
  include ApiPagination

  rescue_from ActiveRecord::RecordInvalid do |e|
    render_error(
      code: Enums::ErrorCodes::Validation::INVALID_PARAMS,
      message: e.record.errors.full_messages.join(", "),
      status: :unprocessable_entity
    )
  end

  rescue_from ActionController::ParameterMissing do |e|
    render_error(
      code: Enums::ErrorCodes::Validation::REQUIRED_FIELD_MISSING,
      message: e.message,
      status: :bad_request
    )
  end

  rescue_from BaseError do |e|
    render_error(
      code: e.code,
      message: e.message,
      status: e.status
    )
  end

  rescue_from StandardError do |e|
    render_error(
      code: "COMMOM_001",
      message: e.message,
      status: :bad_request
    )
  end
end
