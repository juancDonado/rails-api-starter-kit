# frozen_string_literal: true

class User < ApplicationRecord
  # Rails asocia automáticamente los métodos ?, ! y asigna el default 'USERACT'
  enum :user_status_code, {
    inactive: "USERINACT",
    active: "USERACT",
    blocked: "USERBLOCK"
  }, default: "USERACT"

  validates :first_name, presence: true, length: { in: 2..50 }
  validates :second_name, presence: false, length: { in: 2..50 }, allow_blank: true
  validates :first_lastname, presence: true, length: { in: 2..50 }
  validates :second_lastname, presence: true, length: { in: 2..50 }
  validates :email, presence: true, length: { maximum: 100 }
  validates :phone_number, presence: true, length: { maximum: 30, minimum: 10 }
  validates :age, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 18 }

  # Ya no necesitas validar presencia de user_status_code porque el enum se encarga
end
