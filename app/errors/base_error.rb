# frozen_string_literal: true

class BaseError < StandardError
  attr_reader :status, :code

  def initialize(message, status:, code:)
    super(validation_error_message(message))
    @status = status
    @code = code
  end

  private

  def validation_error_message(errors)
    errors.to_h.map do |field, messages|
      "#{field}: #{Array(messages).join(', ')}"
    end.join(", ")
  end
end
