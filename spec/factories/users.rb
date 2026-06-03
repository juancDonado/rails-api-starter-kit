FactoryBot.define do
  factory :user do
    first_name { Faker::Name.first_name }
    second_name { Faker::Name.middle_name }
    first_lastname { Faker::Name.last_name }
    second_lastname { Faker::Name.last_name }
    email { Faker::Internet.email }
    phone_number { Faker::PhoneNumber.phone_number }
    age { rand(18..65) }

    # ✅ CORREGIDO: Selecciona un valor del enum
    user_status_code { %w[active inactive blocked].sample }
    # O si tienes el modelo definido:
    # user_status_code { User.user_status_codes.keys.sample }

    # ✅ Booleano (puede ser true o false)
    status { Faker::Boolean.boolean }

    # ✅ CORREGIDO: Usar Time en lugar de Date para incluir hora
    created_at { Faker::Time.backward(days: 30, period: :all) }
    updated_at { created_at + rand(1..5).hours } # updated_at después de created_at

    # Opcional: asegurar que updated_at >= created_at
    after(:build) do |user|
      user.updated_at = user.created_at + rand(1..24).hours if user.updated_at < user.created_at
    end
  end
end
