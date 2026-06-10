# Online Store

Shoppers can browse products, add items to a cart, check out, leave reviews, and view their order history. Admin users can manage products and view all orders.

## Features

- **Product catalog** — browse products on the home page and product index
- **Product detail page** — view full product info, average rating, reviews, and Add to Cart
- **Shopping cart** — session-based cart with quantity tracking and checkout
- **User accounts** — sign up, log in, log out with `has_secure_password`
- **Order history** — logged-in users see only their orders; admins see all orders
- **Product reviews** — logged-in users can rate (1–5) and comment; edit/delete own reviews only
- **Search and filter** — search products by name or filter by category
- **Admin dashboard** — dedicated admin area at `/admin` with product management, order overview, and store stats

## Models and Associations

```
User
  has_many :orders
  has_many :reviews
  has_many :posts

Product
  has_many :cartitems
  has_many :reviews

Order
  belongs_to :user
  has_many :cartitems

Review
  belongs_to :user
  belongs_to :product

Cart
  has_many :cartitems

Cartitem
  belongs_to :cart (optional after checkout)
  belongs_to :product
  belongs_to :order (optional)
```

## Setup Instructions

### Prerequisites

- Ruby 3.x or later
- Bundler

### Install and run

```bash
cd online_store
bundle install
bin/rails db:setup
bin/rails server
```

Visit [http://localhost:3000](http://localhost:3000).

To reset and reload sample data:

```bash
bin/rails db:seed
```

### Run tests

```bash
bin/rails test
```

## Sample Login Credentials

All seeded accounts use the password `password`.

| Name         | Email               | Role  |
|--------------|---------------------|-------|
| Admin User   | admin@example.com   | Admin |
| Meg Rawson| meg@example.com   | User  |
| Matthew Van Dyke    | matthew@example.com     | User  |

## Known Limitations

- Product images are static filenames in `app/assets/images/` — no file upload support
- Cart is session-based and not tied to user accounts (cart persists only in the browser session)
- Checkout requires login; guest checkout is not supported
- Search uses SQL `LIKE` matching (case behavior depends on the database)
- No payment processing — checkout records a payment type only
- Admin status is a boolean flag on the User model; admins are redirected to the admin dashboard after login


Admins are created via a set true in the seeds file.
admin = User.create!(
  name: "Admin User",
  email: "admin@example.com",
  password: "password",
  password_confirmation: "password",
  admin: true
)
