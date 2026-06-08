class Cartitem < ApplicationRecord
  belongs_to :cart, optional: true
  belongs_to :product
  belongs_to :order, optional: true

  def item_total_price
    product.price * quantity
  end
end
