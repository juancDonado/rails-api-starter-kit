# frozen_string_literal: true
module Users
  class GetUserService
    def self.call(pagination_params = {})
      new.call(pagination_params)
    end

    def initialize(unit_of_work: Orms::ActiveRecordUnitOfWork.new)
      @unit_of_work = unit_of_work
    end

    def call(pagination_params = {})
      @unit_of_work.transaction do |uow|
        user_repository = uow.repository(Users::UserRepository)

        params = { status: true }

        users = QueryBuilder.new(user_repository.index_scope)
                            .filter(params)
                            .sort(id: :desc)
                            .paginate(pagination_params)
                            .result

        {
          data: users,
          meta: pagination_meta(users)
        }
      end
    end

    private

    def pagination_meta(users)
      {
        current_page: users.current_page,
        next_page: users.next_page,
        prev_page: users.prev_page,
        total_pages: users.total_pages,
        total_count: users.total_count,
        per_page: users.limit_value
      }
    end
  end
end
