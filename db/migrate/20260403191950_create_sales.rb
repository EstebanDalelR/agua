class CreateSales < ActiveRecord::Migration[8.1]
  def change
    create_table :sales do |t|
      t.references :client, null: false, foreign_key: true
      t.references :employee, null: false, foreign_key: true
      t.references :vehicle, null: false, foreign_key: true
      t.date :date
      t.string :status
      t.decimal :total
      t.text :notes

      t.timestamps
    end
  end
end
