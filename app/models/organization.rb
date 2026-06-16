class Organization < ApplicationRecord
  has_many :members
  has_many :users, through: :members

  has_many :projects, dependent: :destroy
  has_many :tasks, dependent: :destroy
end
