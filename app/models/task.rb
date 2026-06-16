class Task < ApplicationRecord
  belongs_to :project
  belongs_to :organization
  belongs_to :user

  validates :title, presence: true

  enum :status, {
    todo: 0,
    in_progress: 1,
    done: 2
  }

  after_initialize do
    self.status ||= "todo" if new_record?
  end
end