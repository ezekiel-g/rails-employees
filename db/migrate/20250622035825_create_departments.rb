class CreateDepartments < ActiveRecord::Migration[8.0]
  def change
    create_table :departments do |t|
      t.string :name, null: false
      t.string :code, null: false
      t.string :location, null: false
      t.boolean :is_active, default: true
      t.timestamps null: false

      t.index :code, unique: true

      t.check_constraint 'location IN (\'New York\', \'San Francisco\', ' \
                         '\'London\')', name: 'location_check_constraint'
      t.check_constraint 'CHAR_LENGTH(name) >= 1', name: 'name_min_length'
      t.check_constraint 'CHAR_LENGTH(code) >= 1', name: 'code_min_length'
    end
  end
end
