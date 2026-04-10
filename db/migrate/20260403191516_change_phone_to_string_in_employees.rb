class ChangePhoneToStringInEmployees < ActiveRecord::Migration[8.1]
  def change
    change_column :employees, :phone, :string
  end
end
