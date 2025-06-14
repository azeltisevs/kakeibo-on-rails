class Expense < ApplicationRecord
  belongs_to :category
  validates :target, presence: true
  validates :amount, presence: true, numericality: { greater_than: 0 }


end
