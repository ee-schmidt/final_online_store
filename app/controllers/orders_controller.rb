class OrdersController < ApplicationController
  before_action :require_login
  before_action :set_order, only: %i[ show ]
  before_action :authorize_order_access, only: %i[ show ]

  def index
    @orders = if admin?
      Order.includes(:user).order(created_at: :desc)
    else
      current_user.orders.order(created_at: :desc)
    end
  end

  def show
  end

  def new
    @order = Order.new(name: current_user.name, email: current_user.email)
  end

  def create
    @order = current_user.orders.build(order_params)

    if @order.save
      @order.attach_cart_items(@cart)
      redirect_to @order, notice: "Order was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  private

  def set_order
    @order = Order.find(params.expect(:id))
  end

  def authorize_order_access
    return if admin?
    return if @order.user_id == current_user.id

    redirect_to orders_path, alert: "You are not authorized to view this order."
  end

  def order_params
    params.expect(order: [ :name, :address, :email, :paytype ])
  end
end
