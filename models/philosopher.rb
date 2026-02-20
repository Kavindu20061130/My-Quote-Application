class Philosopher < ApplicationRecord
  # Associations
  # A philosopher can have many quotes.
  # dependent: :restrict_with_exception prevents deletion of a philosopher
  # if any associated quotes exist. This avoids orphaned quotes.
  has_many :quotes, dependent: :restrict_with_exception

  # Validations
  # Ensure a philosopher always has a first and last name
  validates :first_name, presence: true
  validates :last_name, presence: true

  # Scopes
  # Returns only anonymous philosophers (first_name = 'Anonymous', last_name blank)
  scope :anonymous, -> { where(first_name: 'Anonymous', last_name: '') }

  # Custom methods
  # Returns full name of philosopher
  # Uses strip to remove extra whitespace if last_name is blank
  def full_name
    "#{first_name} #{last_name}".strip
  end

  # Returns lifespan in format "birth_year - death_year"
  # If years are missing, returns "Unknown" or "Present"
  def lifespan
    return 'Unknown' if birth_year.blank? && death_year.blank?
    "#{birth_year || 'Unknown'} - #{death_year || 'Present'}"
  end

  # Finds the first anonymous philosopher or creates one if it doesn’t exist
  # Provides a default biography for the created record
  def self.find_or_create_anonymous
    anonymous.first_or_create(
      first_name: 'Anonymous',
      last_name: '',
      biography: 'Unknown philosopher'
    )
  end
end
