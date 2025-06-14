class Expense < ApplicationRecord
  belongs_to :category
  belongs_to :user
  validates :target, presence: true
  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :category, presence: true
  validates :user, presence: true
  validate :category_must_belong_to_the_same_user

  def category_must_belong_to_the_same_user
    errors.add(:category, "must belong to the same user") unless category.user == user
  end
end
