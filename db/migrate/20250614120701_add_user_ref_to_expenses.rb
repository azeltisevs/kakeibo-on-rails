class AddUserRefToExpenses < ActiveRecord::Migration[8.0]
  def change
    add_reference :expenses, :user, null: false, index: true, foreign_key: true
    add_reference :categories, :user, null: false, index: true, foreign_key: true
  end
end
