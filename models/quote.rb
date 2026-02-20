class Quote < ApplicationRecord
  # Associations
  belongs_to :user
  belongs_to :philosopher
  has_many :quote_categories
  has_many :categories, through: :quote_categories

  # Copilot-generated 
  # Prompt: "Add virtual attributes to hold a philosopher's first and last name temporarily in a form"
  # Purpose: Temporarily store philosopher's first and last name when creating a quote
  # Reference: Microsoft. (2025, October 16). Copilot (version 1.25095.161.0) [AI text generation tool]. https://copilot.microsoft.com/
  attr_accessor :philosopher_first_name, :philosopher_last_name
  # End Copilot-generated 


#accepts_nested_attributes_for :quote_categories,reject_if: :all_blank,allow_destroy: true  

# NOTE: Adding `accepts_nested_attributes_for :quote_categories, reject_if: :all_blank, allow_destroy: true`
# causes an issue where the quote category appears blank when creating a new quote.
# This only affects the create action; editing works correctly.
# Multiple attempts to fix this in the VM time remaining was 10 houres so i was unable to fix this issue,
# so it is left as-is for now.


  # Validations
  validates :quote_text, presence: true
  validates :is_public, inclusion: { in: [true, false] }
  validates :user_id, presence: true
  validates :philosopher_id, presence: true



  # Copilot-generated 
  # Prompt: "After deleting a quote, remove the philosopher if they have no other quotes"
  # Purpose: Keep database clean from orphaned philosophers
  # Reference: Microsoft. (2025, October 16). Copilot (version 1.25095.161.0) [AI text generation tool]. https://copilot.microsoft.com/
  after_destroy :cleanup_orphan_philosopher
  # End Copilot-generated 

  # Instance methods
  def public?
    is_public
  end

  def owner_name
    "#{user.first_name} #{user.last_name}"
  end

  def philosopher_name
    "#{philosopher.first_name} #{philosopher.last_name}"
  end

  private

  # Copilot-generated 
  # Prompt: "Method to delete a philosopher if they have no remaining quotes"
  # Purpose: Called after_destroy to cleanup orphaned philosophers
  # Reference: Microsoft. (2025, October 16). Copilot (version 1.25095.161.0) [AI text generation tool]. https://copilot.microsoft.com/
  def cleanup_orphan_philosopher
    philosopher.destroy if philosopher.quotes.reload.empty?
  end
  # End Copilot-generated 
end
