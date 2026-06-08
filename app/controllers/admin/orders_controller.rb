module Admin
  class OrdersController < BaseController
    before_action :set_order, only: %i[ show ]

    def index
      @orders = Order.includes(:user).order(created_at: :desc)
    end

    def show
    end

    private

    def set_order
      @order = Order.find(params.expect(:id))
    end
  end
end
