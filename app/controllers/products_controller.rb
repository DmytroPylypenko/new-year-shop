class ProductsController < ApplicationController
  before_action :require_admin, only: [:new, :create, :edit, :update, :destroy]
  before_action :set_product, only: [:show, :edit, :update, :destroy]

  def index
    @categories = Category.all
    @products = Product.includes(:category).order(created_at: :desc)
    @products = @products.where(category_id: params[:category_id]) if params[:category_id].present?
    @products = @products.where("title LIKE ?", "%#{params[:q]}%") if params[:q].present?
  end

  def show
    @review = Review.new
    @reviews = @product.reviews.includes(:user).order(created_at: :desc)
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to @product, notice: "Товар успішно додано!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @product.update(product_params)
      redirect_to @product, notice: "Товар оновлено!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
    redirect_to products_path, notice: "Товар видалено."
  end

  private

  def set_product
    @product = Product.find(params[:id])
  end

  def product_params
    params.require(:product).permit(:title, :description, :price, :stock, :image_url, :category_id)
  end
end