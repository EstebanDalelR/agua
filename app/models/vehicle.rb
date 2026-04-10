class Vehicle < ApplicationRecord
  belongs_to :user

  validates :plate, presence: true, uniqueness: true
  validates :make, :model, presence: true
end
