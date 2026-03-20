class Restaurant < ApplicationRecord
  has_many :menu_items, dependent: :destroy

  validates :name, presence: { message: "is required" }
  validates :address, presence: { message: "is required" }
  validates :phone, length: { minimum: 10, message: "must be at least 10 digits" }, allow_blank: true
  validates :opening_hours, presence: { message: "is required" }

  def as_json(options = {})
    super(options.merge(include: :menu_items))
  end
end