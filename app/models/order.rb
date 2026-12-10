class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy

  DELIVERY_METHODS = ["Нова Пошта (відділення)", "Укрпошта", "Кур'єр по місту", "Самовивіз"].freeze
  PAYMENT_METHODS = ["Оплата карткою онлайн", "Післяплата при отриманні"].freeze

  validates :delivery_method, :payment_method, :address, presence: true
end