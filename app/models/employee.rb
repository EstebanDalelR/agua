class Employee < ApplicationRecord
  has_many :sales

  validates :name, :phone, presence: true
  validates :personal_id, presence: true, uniqueness: true
end
