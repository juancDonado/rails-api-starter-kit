# frozen_string_literal: true
module Api
  module V1
    class UsersController < ApplicationController
      def index
        users = Users::GetUserService.call(pagination_params)
        render_success(
          data: UserBlueprint.render_as_hash(users[:data]),
          meta: users[:meta]
        )
      end

      def create
        user = Users::CreateUserService.call(create_user_params)
        render_success(data: UserBlueprint.render_as_hash(user))
      end

      private

      def create_user_params
        params.require(:user).permit(
          :first_name,
          :second_name,
          :first_lastname,
          :second_lastname,
          :email,
          :phone_number,
          :age,
          :user_status_code
        )
      end

      def pagination_params
        params.permit(
          :page,
          :per_page
        )
      end
    end
  end
end
