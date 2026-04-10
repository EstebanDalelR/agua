class CreateEmployees < ActiveRecord::Migration[8.1]
  def change
    create_table :employees do |t|
      t.string :name
      t.string :personal_id
      t.integer :phone

      t.timestamps
    end
  end
end
