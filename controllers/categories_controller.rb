class CategoriesController < ApplicationController
  # Before these actions, find the category first
  before_action :set_category, only: %i[show edit update destroy]

  # GET /categories
  # Show all categories
  def index
    @categories = Category.all
  end

  # GET /categories/:id
  # Show a single category
  def show
    # @category is already set by set_category
  end

  # GET /categories/new
  # Show form to create a new category
  def new
    @category = Category.new
  end

  # GET /categories/:id/edit
  # Show form to edit an existing category
  def edit
    # @category is already set by set_category
  end

  # POST /categories
  # Save a new category to the database
  def create
    @category = Category.new(category_params)

    respond_to do |format|
      if @category.save
        # If saved successfully, go to the category page
        format.html { redirect_to @category, notice: "Category was successfully created." }
        format.json { render :show, status: :created, location: @category }
      else
        # If save fails, show the new category form again
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @category.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /categories/:id
  # Update an existing category
  def update
    respond_to do |format|
      if @category.update(category_params)
        # If updated successfully, go to the category page
        format.html { redirect_to @category, notice: "Category was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @category }
      else
        # If update fails, show the edit form again
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @category.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /categories/:id
  # Remove a category from the database
  def destroy
    @category.destroy!
    # After deletion, go back to the list of categories
    respond_to do |format|
      format.html { redirect_to categories_path, notice: "Category was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

    # Find a category by its ID
    def set_category
      @category = Category.find(params[:id])
    end

    # Only allow the :name field to be submitted
    def category_params
      params.require(:category).permit(:name)
    end
end
