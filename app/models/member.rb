class Member < ApplicationRecord
  belongs_to :user
  belongs_to :organization

  enum :role, {
    member: 0,
    admin: 1,
    owner: 2
  }, default: :member
end
