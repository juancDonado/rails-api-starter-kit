module Users
  class CreateUserService
    def self.call(params)
      new.call(params)
    end

    def initialize(contract: Users::CreateUserContract.new, unit_of_work: Orms::ActiveRecordUnitOfWork.new)
      @contract = contract
      @unit_of_work = unit_of_work
    end

    def call(params)
      user_params = params.to_h.symbolize_keys
      validation = @contract.call(user_params)

      unless validation.success?
        raise BaseError.new(
          validation.errors,
          status: :bad_request,
          code: Enums::ErrorCodes::Validation::INVALID_PARAMS
        )
      end

      @unit_of_work.transaction do |uow|
        user_repository = uow.repository(Users::UserRepository)

        user = user_repository.create_user(user_params)

        user if user.save!
      end
    end
  end
end
