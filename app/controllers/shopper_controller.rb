class ShopperController < ApplicationController
  def index
    load_categories
    @allproducts = filter_products(Product.all)
  end
end
