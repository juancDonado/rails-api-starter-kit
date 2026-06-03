# frozen_string_literal: true

module Enums
  module ErrorCodes
    module Auth
      INVALID_TOKEN = "AUTH_001"
      EXPIRED_TOKEN = "AUTH_002"
      INVALID_CREDENTIALS = "AUTH_003"
      ACCESS_DENIED = "AUTH_004"
      MISSING_TOKEN = "AUTH_005"

      ALL = [
        INVALID_TOKEN,
        EXPIRED_TOKEN,
        INVALID_CREDENTIALS,
        ACCESS_DENIED,
        MISSING_TOKEN
      ].freeze
    end

    module User
      NOT_FOUND = "USER_001"
      BLOCKED = "USER_002"
      ALREADY_EXISTS = "USER_003"
      INVALID_STATUS = "USER_004"

      ALL = [
        NOT_FOUND,
        BLOCKED,
        ALREADY_EXISTS,
        INVALID_STATUS
      ].freeze
    end

    module Validation
      INVALID_PARAMS = "VALIDATION_001"
      REQUIRED_FIELD_MISSING = "VALIDATION_002"
      INVALID_FORMAT = "VALIDATION_003"

      ALL = [
        INVALID_PARAMS,
        REQUIRED_FIELD_MISSING,
        INVALID_FORMAT
      ].freeze
    end

    module Server
      INTERNAL_ERROR = "SERVER_001"
      SERVICE_UNAVAILABLE = "SERVER_002"
      TIMEOUT = "SERVER_003"

      ALL = [
        INTERNAL_ERROR,
        SERVICE_UNAVAILABLE,
        TIMEOUT
      ].freeze
    end
  end
end
