class QuotesController < ApplicationController
  # Find the quote before show, edit, update, and destroy
  before_action :set_quote, only: %i[show edit update destroy]
  # Require login for all actions except index and show
  before_action :require_login, except: [:index, :show]

  # GET /quotes
  # Show latest 10 public quotes of the logged-in user
  def index
  if current_user
    @quotes = current_user.quotes.where(is_public: true)
                                 .order(created_at: :desc)
                                 .limit(10)
  else
    # Show all public quotes from all users
    @quotes = Quote.where(is_public: true)
                   .order(created_at: :desc)
                   .limit(10)
  end
end


  # GET /quotes/:id
  # Show a single quote
  def show
    # @quote is already set by set_quote
  end

  # GET /quotes/new
  # Show form to create a new quote
  def new
    @quote = Quote.new
    4.times { @quote.quote_categories.build } # prepare 4 nested category fields
  end

  # GET /quotes/:id/edit
  # Show form to edit an existing quote
  def edit
    @quote = Quote.find(params[:id])
    # Add one empty category field if none exist
    @quote.quote_categories.build if @quote.quote_categories.empty?
  end

  # POST /quotes
  # Save a new quote
  def create
    # Exclude philosopher fields from quote table
    @quote = Quote.new(
      quote_params.except(:philosopher_first_name, :philosopher_last_name, :philosopher_birth_year, :philosopher_death_year)
    )
    @quote.user = current_user

    # Handle philosopher separately
    first_name = params[:quote][:philosopher_first_name].strip
    last_name  = params[:quote][:philosopher_last_name].strip
    birth_year = params[:quote][:philosopher_birth_year].presence
    death_year = params[:quote][:philosopher_death_year].presence

    if first_name.present? || last_name.present?
      # Find existing philosopher or create a new one
      @quote.philosopher = Philosopher.find_or_create_by(first_name: first_name, last_name: last_name) do |p|
        p.birth_year = birth_year
        p.death_year = death_year
      end
    end

    respond_to do |format|
      if @quote.save
        # Handle nested categories
        @quote.quote_categories.each do |qc|
          if qc.category_id.present?
            qc.category = Category.find(qc.category_id)
            qc.save
          else
            qc.destroy
          end
        end

        format.html { redirect_to quote_url(@quote), notice: "Quote was successfully created." }
        format.json { render :show, status: :created, location: @quote }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @quote.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /quotes/:id
  # Update an existing quote
  def update
    # Exclude philosopher fields from mass assignment
    @quote.assign_attributes(quote_params.except(:philosopher_first_name, :philosopher_last_name, :philosopher_birth_year, :philosopher_death_year))

    # Handle philosopher separately
    first_name = params[:quote][:philosopher_first_name].strip
    last_name  = params[:quote][:philosopher_last_name].strip
    birth_year = params[:quote][:philosopher_birth_year].presence
    death_year = params[:quote][:philosopher_death_year].presence

    if first_name.present? || last_name.present?
      # Find existing philosopher or create new one
      @quote.philosopher = Philosopher.find_or_create_by(first_name: first_name, last_name: last_name) do |p|
        p.birth_year = birth_year
        p.death_year = death_year
      end
    end

    respond_to do |format|
      if @quote.save
        # Handle nested categories
        @quote.quote_categories.each do |qc|
          if qc.category_id.present?
            qc.category = Category.find(qc.category_id)
            qc.save
          else
            qc.destroy
          end
        end

        format.html { redirect_to quote_url(@quote), notice: "Quote was successfully updated." }
        format.json { render :show, status: :ok, location: @quote }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @quote.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /quotes/:id
  # Delete a quote
  def destroy
    @quote.destroy
    respond_to do |format|
      format.html { redirect_to quotes_url, notice: "Quote was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private

  # Find a quote by ID
  def set_quote
    @quote = Quote.find(params[:id])
  end

  # Allow only trusted parameters
  # Includes nested attributes for categories
  def quote_params
    params.require(:quote).permit(
      :user_id,
      :quote_text,
      :publication_year,
      :comment,
      :is_public,
      :philosopher_first_name,
      :philosopher_last_name,
      :philosopher_birth_year,
      :philosopher_death_year,
       quote_categories_attributes: [:category_id]
    )
  end
end


