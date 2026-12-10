class OrdersController < ApplicationController
  before_action :require_login

  def index
    @orders = admin_user? ? Order.all.order(created_at: :desc) : current_user.orders.order(created_at: :desc)
  end

  def show
    @order = Order.find(params[:id])
    redirect_to orders_path unless @order.user == current_user || admin_user?
  end

  def new
    redirect_to cart_path, alert: "Корзина порожня!" if current_cart.empty?
    @order = Order.new
  end

  def create
    @order = current_user.orders.build(order_params)
    @order.status = "Оплачено / В обробці"

    total = 0
    current_cart.each do |product_id, quantity|
      product = Product.find_by(id: product_id)
      next unless product

      total += product.price * quantity
      @order.order_items.build(product: product, quantity: quantity, price: product.price)
    end

    @order.total_price = total

    if @order.save
      session[:cart] = {}
      redirect_to @order, notice: "Замовлення успішно оформлено та оплачено!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def order_params
    params.require(:order).permit(:delivery_method, :payment_method, :address)
  end
end