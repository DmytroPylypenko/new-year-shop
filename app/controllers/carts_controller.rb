class CartsController < ApplicationController
  def show
    @cart_items = []
    @total_price = 0

    current_cart.each do |product_id, quantity|
      product = Product.find_by(id: product_id)
      next unless product

      subtotal = product.price * quantity
      @total_price += subtotal
      @cart_items << { product: product, quantity: quantity, subtotal: subtotal }
    end
  end

  def add
    product_id = params[:product_id].to_s
    current_cart[product_id] = (current_cart[product_id] || 0) + 1
    redirect_back fallback_location: root_path, notice: "Товар додано до корзини!"
  end

  def update_quantity
    product_id = params[:product_id].to_s
    qty = params[:quantity].to_i
    if qty > 0
      current_cart[product_id] = qty
    else
      current_cart.delete(product_id)
    end
    redirect_to cart_path
  end

  def remove
    current_cart.delete(params[:product_id].to_s)
    redirect_to cart_path, notice: "Товар видалено з корзини."
  end
end