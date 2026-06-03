# frozen_string_literal: true
module Users
  class UserRepository
    def initialize(context: nil)
      @context = context
    end

    def index_scope
      User.all
    end

    def get_users
      Database::QueryBuilder.call(
        User.all,
        filters: { status: true },
        pagination_eneable: true,
        pagination_params: { page: 1, per_page: 10 }
      )
      # Use AR model directly; connection is available via @connection if needed
      User.where(status: true)
    end

    def create_user(params)
      User.create(params)
    end

    def find_user_by_params(params)
      conditions = params.compact_blank

      return nil if conditions.empty?

      User.select(
        :first_name,
        :second_name,
        :first_lastname,
        :second_lastname,
        :email,
        :phone_number,
        :age,
        :user_status_code
      ).find_by(conditions)
    end
  end
end
