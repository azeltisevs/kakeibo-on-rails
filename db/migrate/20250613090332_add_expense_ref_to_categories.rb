class AddExpenseRefToCategories < ActiveRecord::Migration[8.0]
  def change
    add_reference :expenses, :categories, null: false, foreign_key: true
  end
end
