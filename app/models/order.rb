class Order < ApplicationRecord
  belongs_to :user
  has_many :cartitems, dependent: :nullify

  def attach_cart_items(cart)
    cart.cartitems.each do |item|
      item.update(cart_id: nil, order_id: id)
    end
  end
end
