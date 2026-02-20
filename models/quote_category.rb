class QuoteCategory < ApplicationRecord
  # Associations
  # Each QuoteCategory belongs to a single quote and a single category.
  # This sets up the join table for a many-to-many relationship between quotes and categories.
  belongs_to :quote
  belongs_to :category


  

  # Validations
  # Ensures that a QuoteCategory always has a valid quote_id and category_id
  # This prevents creating a join record without linking to a quote or category
  validates :quote_id, presence: true
  validates :category_id, presence: true
end
