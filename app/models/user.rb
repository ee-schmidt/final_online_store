class User < ApplicationRecord
  has_secure_password

  has_many :posts, dependent: :destroy
  has_many :orders, dependent: :destroy
  has_many :reviews, dependent: :destroy

  validates :name, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: false }

  before_save { self.email = email.downcase }
end
