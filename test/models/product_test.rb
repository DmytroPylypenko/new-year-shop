require "test_helper"

class ProductTest < ActiveSupport::TestCase
  test "валідний товар зберігається успішно" do
    category = Category.create!(name: "Ялинки")
    product = Product.new(title: "Сосна 150 см", price: 1200, stock: 5, category: category)
    assert product.valid?
  end

  test "товар без назви або з від'ємною ціною невалідний" do
    category = Category.create!(name: "Декор")
    product = Product.new(title: "", price: -10, category: category)
    assert_not product.valid?
  end

  test "розрахунок середнього рейтингу" do
    user = User.create!(name: "Тест", email: "test@example.com", password: "123")
    category = Category.create!(name: "Гірлянди")
    product = Product.create!(title: "LED", price: 300, stock: 10, category: category)
    Review.create!(user: user, product: product, rating: 5, content: "Супер")
    Review.create!(user: user, product: product, rating: 3, content: "Норм")
    assert_equal 4.0, product.average_rating
  end
end