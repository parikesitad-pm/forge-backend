class User < ApplicationRecord
  has_secure_password

  has_many :members
  has_many :organizations, through: :members

  has_many :tasks

  validates :email, presence: true, uniqueness: true
  validates :password, length: { minimum: 6 }
end
