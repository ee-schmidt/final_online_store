module Admin
  class DashboardController < BaseController
    def index
      @product_count = Product.count
      @order_count = Order.count
      @user_count = User.count
      @review_count = Review.count
      @recent_orders = Order.includes(:user).order(created_at: :desc).limit(5)
    end
  end
end
