class User < ApplicationRecord
  # Associations
  # A user can have many quotes. If a user is deleted, all their quotes are also deleted.
  has_many :quotes, dependent: :destroy

  # A user optionally belongs to a team. The team association can be nil.
  belongs_to :team, optional: true

  # Adds methods to set and authenticate against a BCrypt password.
  # This requires a password_digest column in the users table.
  has_secure_password

  # Validations
  # Ensures that first name, last name, email address, and status are always present
  validates :first_name, :last_name, :email_address, :status, presence: true

  # Ensures that email addresses are unique across all users
  validates :email_address, uniqueness: true

  # Custom methods

  # Returns the user's full name
  def full_name
    "#{first_name} #{last_name}"
  end

  # Returns true if the user is an admin
  def admin?
    role_is_admin
  end

  # Returns true if the user is active
  def active?
    status == "active"
  end
end
