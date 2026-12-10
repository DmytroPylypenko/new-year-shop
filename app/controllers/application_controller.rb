class ApplicationController < ActionController::Base
  helper_method :current_user, :logged_in?, :admin_user?, :cart_count

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def logged_in?
    current_user.present?
  end

  def admin_user?
    logged_in? && current_user.admin?
  end

  def require_login
    unless logged_in?
      redirect_to login_path, alert: "Будь ласка, увійдіть в акаунт."
    end
  end

  def require_admin
    unless admin_user?
      redirect_to root_path, alert: "Доступ дозволено лише адміністратору."
    end
  end

  def current_cart
    session[:cart] ||= {}
  end

  def cart_count
    current_cart.values.sum
  end
end