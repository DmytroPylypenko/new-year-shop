class ReviewsController < ApplicationController
  before_action :require_login

  def create
    @product = Product.find(params[:product_id])
    @review = @product.reviews.build(review_params.merge(user: current_user))
    if @review.save
      redirect_to @product, notice: "Дякуємо за ваш відгук!"
    else
      redirect_to @product, alert: "Не вдалося додати відгук. Перевірте оцінку та текст."
    end
  end

  def destroy
    @review = Review.find(params[:id])
    if @review.user == current_user || admin_user?
      @review.destroy
      redirect_to @review.product, notice: "Відгук видалено."
    else
      redirect_to @review.product, alert: "Немає прав на видалення."
    end
  end

  private

  def review_params
    params.require(:review).permit(:rating, :content)
  end
end