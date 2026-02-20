json.extract! user, :id, :first_name, :last_name, :email_address, :password_digest, :role_is_admin, :status, :created_at, :updated_at
json.url user_url(user, format: :json)
