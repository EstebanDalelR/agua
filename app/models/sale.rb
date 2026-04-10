class Sale < ApplicationRecord
  belongs_to :client
  belongs_to :employee
  belongs_to :vehicle

  has_many :sale_items, dependent: :destroy
  accepts_nested_attributes_for :sale_items, reject_if: :all_blank, allow_destroy: true

  validates :date, :status, presence: true

  before_save :calculate_total

  private

  def calculate_total
    self.total = sale_items.reject(&:marked_for_destruction?).sum { |item| item.quantity.to_i * item.unit_price.to_f }
  end
end
