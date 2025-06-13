json.extract! expense, :id, :target, :amount, :created_at, :updated_at
json.url expense_url(expense, format: :json)
