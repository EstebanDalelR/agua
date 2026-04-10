class CreateVehicles < ActiveRecord::Migration[8.1]
  def change
    create_table :vehicles do |t|
      t.string :plate
      t.string :make
      t.string :model
      t.integer :year
      t.string :color
      t.string :status
      t.string :current_location
      t.text :notes
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
