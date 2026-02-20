class HomeController < ApplicationController
  # GET / (home page)
  # Show the latest 10 quotes on the home page
  def index
    # Includes user info to avoid extra database queries (eager loading)
    # Orders quotes by newest first and limits to 10
    @quotes = Quote.includes(:user).order(created_at: :desc).limit(10)
  end

  # GET /uquotes
  # Show all quotes created by the currently logged-in user
  def uquotes
    # Includes categories info to avoid extra queries
    # Filters quotes by the current user's ID stored in session
    @quotes = Quote.includes(:categories).where(user_id: session[:user_id])
  end
end


# 