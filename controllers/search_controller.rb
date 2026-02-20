class SearchController < ApplicationController
  # GET /search
  # Search quotes by category name
  def index
    # Get the category name from search form
    category_query = params[:category]

    if category_query.present?
      # Find quotes that belong to categories matching the search
      # - joins(:categories) connects quotes to their categories
      # - LOWER(...) and downcase make search case-insensitive
      # - %...% allows partial matches
      # - distinct ensures no duplicate quotes if multiple categories match
      @quotes = Quote.joins(:categories)
                     .where("LOWER(categories.name) LIKE ?", "%#{category_query.downcase}%")
                     .distinct
    end
  end
end
