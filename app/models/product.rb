class Product < ApplicationRecord
  validates(:name, :description, :image, :category, presence: true)
  validates(:price, numericality: { greater_than_or_equal_to: 0.01 })
  validates :image,
    format: {
      with: /\.(gif|jpe?g|png)\z/i,
      message: "must be a GIF, JPG, or PNG file"
    }
  validates(:name, uniqueness: true)

  has_many :cartitems
  has_many :reviews, dependent: :destroy

  before_destroy :make_sure_no_cart_items_under_this_product

  scope :search_by_name, ->(query) {
    where("name LIKE ?", "%#{sanitize_sql_like(query)}%") if query.present?
  }

  scope :filter_by_category, ->(category) {
    where(category: category) if category.present?
  }

  def average_rating
    reviews.average(:rating)&.round(1) || 0
  end

  def make_sure_no_cart_items_under_this_product
    cartitems.empty?
  end
end
