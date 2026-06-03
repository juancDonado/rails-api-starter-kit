module Users
  class CreateUserContract < Dry::Validation::Contract
    params do
      required(:first_name).filled(:string)
      optional(:second_name).filled(:string)

      required(:first_lastname).filled(:string)
      required(:second_lastname).filled(:string)

      required(:email).filled(:string)

      required(:phone_number).filled(:string)

      required(:age).filled(:integer)

      optional(:user_status_code).value(:string)
    end

    rule(:email) do
      key.failure("debe tener un formato de correo electrónico válido") unless URI::MailTo::EMAIL_REGEXP.match?(value)
      email_existing = Users::UserRepository.new.find_user_by_params(email: value)
      key.failure("el email ya se encuentra registrado") if email_existing.present?
    end

    rule(:phone_number) do
      key.failure("debe contener un número telefónico válido") unless /\A[0-9+\-\s()]+\z/.match?(value)
      phone_number_existing = Users::UserRepository.new.find_user_by_params(phone_number: value)
      kei.failure("El número telefónico ya se encuentra registrado") if phone_number_existing.present?
    end

    rule(:age) do
      key.failure("debe ser mayor o igual a 18 años") if value < 18
    end
  end
end
