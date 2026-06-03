class UserBlueprint < Blueprinter::Base
  identifier :id

  fields :first_name,
         :second_name,
         :first_lastname,
         :second_lastname,
         :email,
         :phone_number,
         :age,
         :user_status_code
end
