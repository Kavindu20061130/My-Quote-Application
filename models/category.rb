class Category < ApplicationRecord
  
  # Associations
  # Each category can have many quote_categories (join table between quotes and categories)
  # If a category is deleted, all its associated quote_categories will also be deleted
  has_many :quote_categories, dependent: :destroy
  
  # Through quote_categories, a category can be associated with many quotes
  has_many :quotes, through: :quote_categories


  # Nested Attributes
  # Allows creating or updating quote_categories directly from a category form
  # - allow_destroy: allows deleting nested quote_categories from the form
  # - reject_if: :all_blank prevents saving a quote_category if all fields are empty
  accepts_nested_attributes_for :quote_categories, allow_destroy: true, reject_if: :all_blank

  
  # Validations
  # Ensures a category has a name and that the name is unique across all categories
  validates :name, presence: true, uniqueness: true  # Example: "Metaphysics"
  validates :category_id, presence: true

  
  # Custom Methods
  
  # Allows searching categories by name, case-insensitive
  def self.search_by_name(term)
    where('name ILIKE ?', "%#{term}%")
  end
end
