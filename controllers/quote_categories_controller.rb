class QuoteCategoriesController < ApplicationController
  # Find the quote_category before show, edit, update, and destroy actions
  before_action :set_quote_category, only: %i[show edit update destroy]

  # GET /quote_categories
  # Show all quote-category links
  def index
    @quote_categories = QuoteCategory.all
  end

  # GET /quote_categories/:id
  # Show one quote-category link
  def show
    # @quote_category is already set by set_quote_category
  end

  # GET /quote_categories/new
  # Show form to create a new quote-category link
  def new
    @quote_category = QuoteCategory.new
  end

  # GET /quote_categories/:id/edit
  # Show form to edit an existing quote-category link
  def edit
    # @quote_category is already set by set_quote_category
  end

  # POST /quote_categories
  # Save a new quote-category link to the database
  def create
    @quote_category = QuoteCategory.new(quote_category_params)

    respond_to do |format|
      if @quote_category.save
        # If saved successfully, go to the quote-category page
        format.html { redirect_to @quote_category, notice: "Quote category was successfully created." }
        format.json { render :show, status: :created, location: @quote_category }
      else
        # If save fails, show the new form again
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @quote_category.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /quote_categories/:id
  # Update an existing quote-category link
  def update
    respond_to do |format|
      if @quote_category.update(quote_category_params)
        # If updated successfully, go to the quote-category page
        format.html { redirect_to @quote_category, notice: "Quote category was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @quote_category }
      else
        # If update fails, show the edit form again
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @quote_category.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /quote_categories/:id
  # Remove a quote-category link from the database
  def destroy
    @quote_category.destroy!
    # After deletion, go back to the list of quote-category links
    respond_to do |format|
      format.html { redirect_to quote_categories_path, notice: "Quote category was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

    # Find a quote-category link by its ID
    def set_quote_category
      @quote_category = QuoteCategory.find(params[:id])
    end

    # Only allow the quote_id and category_id to be submitted
    # This prevents unwanted changes to other data
    def quote_category_params
      params.require(:quote_category).permit(:quote_id, :category_id)
    end
end
