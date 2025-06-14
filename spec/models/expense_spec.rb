require 'rails_helper'

RSpec.describe Expense, type: :model do
  describe 'validations' do
    it 'validates presence of target' do
      category = Category.new name: 'groceries'
      expense = Expense.new target: nil, amount: 5, category: category
      expect(expense.valid?).to eq(false)
      expect(expense.errors.messages[:target].present?).to eq(true)

      expense = Expense.new target: 'Target', amount: 5, category: category

      expect(expense.valid?).to eq(true)
      expect(expense.errors.messages[:target].present?).to eq(false)
    end
  end
end
