require "test_helper"

class ShopFlowTest < ActionDispatch::IntegrationTest
  setup do
    @category = Category.create!(name: "Іграшки")
    @product = Product.create!(title: "Зірка на верхівку", price: 250, stock: 10, category: @category)
    @user = User.create!(name: "Клієнт", email: "client@test.ua", password: "password")
  end

  test "перегляд каталогу, додавання в корзину та оформлення замовлення" do
    get root_path
    assert_response :success

    post add_to_cart_path(@product)
    assert_redirected_to root_path

    post login_path, params: { email: @user.email, password: "password" }
    assert_redirected_to root_path

    post orders_path, params: {
      order: {
        delivery_method: "Нова Пошта (відділення)",
        address: "м. Івано-Франківськ, №1",
        payment_method: "Оплата карткою онлайн"
      }
    }
    assert_redirected_to Order.last
    assert_equal 250, Order.last.total_price
  end
end