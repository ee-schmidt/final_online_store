class ReviewsController < ApplicationController
  before_action :require_login
  before_action :set_product
  before_action :set_review, only: %i[ edit update destroy ]
  before_action :authorize_review, only: %i[ edit update destroy ]

  def create
    @review = @product.reviews.build(review_params)
    @review.user = current_user

    if @review.save
      redirect_to @product, notice: "Review was successfully added."
    else
      redirect_to @product, alert: @review.errors.full_messages.to_sentence
    end
  end

  def edit
  end

  def update
    if @review.update(review_params)
      redirect_to @product, notice: "Review was successfully updated."
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @review.destroy!
    redirect_to @product, notice: "Review was successfully deleted."
  end

  private

  def set_product
    @product = Product.find(params.expect(:product_id))
  end

  def set_review
    @review = @product.reviews.find(params.expect(:id))
  end

  def authorize_review
    return if @review.user_id == current_user.id

    redirect_to @product, alert: "You are not authorized to modify this review."
  end

  def review_params
    params.expect(review: [ :rating, :comment ])
  end
end
