Cartitem.delete_all
Cart.delete_all
Review.delete_all
Order.delete_all
Post.delete_all
User.delete_all
Product.delete_all

admin = User.create!(
  name: "Admin User",
  email: "admin@example.com",
  password: "password",
  password_confirmation: "password",
  admin: true
)

meg = User.create!(
  name: "Meg Rawson",
  email: "meg@example.com",
  password: "password",
  password_confirmation: "password"
)

matthew = User.create!(
  name: "Matthew Van Dyke",
  email: "matthew@example.com",
  password: "password",
  password_confirmation: "password"
)

c_book = Product.create!(
  name: "The C Programming Language",
  description: %{
    We have improved the exposition of critical features,
    such as pointers, that are central to C programming.
  },
  category: "Programming",
  image: "cp.png",
  price: 28.00
)

ruby_book = Product.create!(
  name: "Programming Ruby 1.9 & 2.0",
  description: %{
    Ruby is the fastest growing and most exciting dynamic
    language out there.
  },
  category: "Ruby",
  image: "ruby.jpg",
  price: 59.95
)

rails_book = Product.create!(
  name: "Ruby on Rails Tutorial",
  description: %{
    Best-selling author and leading Rails developer Michael Hartl
    teaches Rails by guiding you through the development of three
    example applications of increasing sophistication.
  },
  category: "Web Development",
  image: "rrt.png",
  price: 49.99
)

Review.create!(user: meg, product: ruby_book, rating: 5, comment: "Excellent introduction to Ruby. Very thorough and well written.")
Review.create!(user: matthew, product: ruby_book, rating: 4, comment: "Great reference, though a bit dated on version specifics.")
Review.create!(user: meg, product: rails_book, rating: 5, comment: "Perfect for learning Rails from scratch.")
Review.create!(user: matthew, product: c_book, rating: 5, comment: "The classic C book. Still relevant after all these years.")
Review.create!(user: admin, product: rails_book, rating: 4, comment: "Solid tutorial with practical examples.")

meg_order = Order.create!(
  user: meg,
  name: "Meg Rawson",
  address: "528 Chapman Ct. Santa Clara, CA 95050",
  email: "meg@example.com",
  paytype: "Credit Card"
)

matthew_order = Order.create!(
  user: matthew,
  name: "Matthew Van Dyke",
  address: "500 El Camino Real Santa Clara, CA 95050",
  email: "matthew@example.com",
  paytype: "PayPal"
)

Cartitem.create!(order: meg_order, product: ruby_book, quantity: 1, cart_id: nil)
Cartitem.create!(order: meg_order, product: rails_book, quantity: 2, cart_id: nil)
Cartitem.create!(order: matthew_order, product: c_book, quantity: 1, cart_id: nil)

puts "Seeded #{User.count} users, #{Product.count} products, #{Order.count} orders, and #{Review.count} reviews."
