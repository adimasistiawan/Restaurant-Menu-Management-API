class MenuItem < ApplicationRecord
  belongs_to :restaurant

  validates :name, presence: { message: "is required" }

  validates :price,
    presence: { message: "is required" },
    numericality: {
      greater_than_or_equal_to: 0,
      message: "must be greater than or equal to 0"
    }

  CATEGORIES = %w[appetizer main dessert drink].freeze
  validates :category, inclusion: {
    in: CATEGORIES,
    message: "%{value} is not a valid category"
  }

  validates :is_available,
    inclusion: {
      in: [true, false],
      message: "must be true or false"
    }
end