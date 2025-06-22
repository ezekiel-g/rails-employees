class CreateEmployees < ActiveRecord::Migration[8.0]
  def change
    create_table :employees do |t|
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :title, null: false
      t.references :department,
                   foreign_key: { on_delete: :cascade },
                   index: true
      t.string :email, null: false
      t.string :country_code, null: false
      t.string :phone_number, null: false
      t.boolean :is_active, default: true
      t.date :hire_date, null: false
      t.timestamps null: false

      t.index :email, unique: true

      t.check_constraint(
        'email REGEXP "^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"',
        name: 'email_format'
      )
      t.check_constraint(
        'country_code REGEXP "^[0-9]{1,4}$"',
        name: 'country_code_format'
      )
      t.check_constraint(
        'phone_number REGEXP "^[0-9]{7,15}$"',
        name: 'phone_number_format'
      )
    end
  end
end
