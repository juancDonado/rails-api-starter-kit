module ApiResponse
  extend ActiveSupport::Concern

  def render_success(data: {}, meta: {}, status: :ok)
    render json: {
      success: true,
      data: data,
      meta: meta,
      request_id: request.request_id
    }, status: status
  end

  def render_error(code:, message:, status:)
    render json: {
      success: false,
      error: {
        code: code,
        message: message
      },
      request_id: request.request_id
    }, status: status
  end
end
