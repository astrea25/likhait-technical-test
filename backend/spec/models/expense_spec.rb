require 'rails_helper'

RSpec.describe Expense, type: :model do
  let(:category) { Category.create!(name: "Food") }

  describe "validations" do
    it "is valid with valid attributes" do
      expense = Expense.new(
        description: "Test expense",
        amount: 10.00,
        date: Date.current,
        category: category
      )
      expect(expense).to be_valid
    end

    it "is not valid with a future date" do
      expense = Expense.new(
        description: "Test expense",
        amount: 10.00,
        date: Date.current + 1.day,
        category: category
      )
      expect(expense).not_to be_valid
      expect(expense.errors[:date]).to include("cannot be in the future")
    end

    it "is valid with today's date" do
      expense = Expense.new(
        description: "Test expense",
        amount: 10.00,
        date: Date.current,
        category: category
      )
      expect(expense).to be_valid
    end

    it "is valid with a past date" do
      expense = Expense.new(
        description: "Test expense",
        amount: 10.00,
        date: Date.current - 1.day,
        category: category
      )
      expect(expense).to be_valid
    end
  end
end
