class Product < ApplicationRecord
  belongs_to :category
  has_many :reviews, dependent: :destroy
  has_many :order_items, dependent: :destroy

  validates :title, :price, presence: true
  validates :price, numericality: { greater_than: 0 }

  def average_rating
    reviews.average(:rating)&.round(1) || 0
  end
end