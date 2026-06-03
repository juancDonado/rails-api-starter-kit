class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :first_name, null: false, limit: 50
      t.string :second_name, null: true, limit: 50
      t.string :first_lastname, null: false, limit: 50
      t.string :second_lastname, null: false, limit: 50
      t.string :email, null: false, limit: 100
      t.string :phone_number, null: false, limit: 20
      t.integer :age, null: false
      t.string :user_status_code, null: false, default: "USERACT"
      t.boolean :status, null: false, default: true
      t.timestamps
    end

    add_index :users, :user_status_code
    add_index :users, :email, unique: true
    add_index :users, :phone_number, unique: true

    add_index :users, [:email, :phone_number]
  end
end
