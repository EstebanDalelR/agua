class Client < ApplicationRecord
  has_many :sales

  validates :name, presence: true
  validates :rif, uniqueness: true, allow_blank: true
end
