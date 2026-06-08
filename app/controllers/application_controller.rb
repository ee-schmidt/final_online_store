class ApplicationController < ActionController::Base
  include CurrentCart

  before_action :set_cart

  helper_method :current_user, :logged_in?, :admin?

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def logged_in?
    current_user.present?
  end

  def admin?
    logged_in? && current_user.admin?
  end

  def log_in(user)
    session[:user_id] = user.id
  end

  def log_out
    session.delete(:user_id)
    @current_user = nil
  end

  def require_login
    return if logged_in?

    redirect_to login_path, alert: "Please log in to continue."
  end

  def require_admin
    return if admin?

    redirect_to root_path, alert: "Admin access required."
  end

  def after_login_path_for(user)
    user.admin? ? admin_root_path : root_path
  end

  def filter_products(scope)
    scope = scope.search_by_name(params[:search]) if params[:search].present?
    scope = scope.filter_by_category(params[:category]) if params[:category].present?
    scope
  end

  def load_categories
    @categories = Product.distinct.pluck(:category).compact.sort
  end
end
