# Controller to manage philosophers
# Handles showing, creating, updating, and deleting philosopher records
class PhilosophersController < ApplicationController
  # Find the philosopher before show, edit, update, and destroy actions
  before_action :set_philosopher, only: %i[show edit update destroy]

  # GET /philosophers
  # Show all philosophers
  def index
    @philosophers = Philosopher.all
  end

  # GET /philosophers/:id
  # Show one philosopher by ID
  def show
    # @philosopher is already set by set_philosopher
  end

  # GET /philosophers/new
  # Show form to create a new philosopher
  def new
    @philosopher = Philosopher.new
  end

  # GET /philosophers/:id/edit
  # Show form to edit an existing philosopher
  def edit
    # @philosopher is already set by set_philosopher
  end

  # POST /philosophers
  # Save a new philosopher to the database
  def create
    @philosopher = Philosopher.new(philosopher_params)

    respond_to do |format|
      if @philosopher.save
        # If saved successfully, go to the philosopher's page
        format.html { redirect_to @philosopher, notice: "Philosopher was successfully created." }
        format.json { render :show, status: :created, location: @philosopher }
      else
        # If save fails, show the new form again
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @philosopher.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /philosophers/:id
  # Update an existing philosopher
  def update
    respond_to do |format|
      if @philosopher.update(philosopher_params)
        # If updated successfully, go to the philosopher's page
        format.html { redirect_to @philosopher, notice: "Philosopher was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @philosopher }
      else
        # If update fails, show the edit form again
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @philosopher.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /philosophers/:id
  # Remove a philosopher from the database
  def destroy
    @philosopher.destroy!
    # After deletion, go back to the list of philosophers
    respond_to do |format|
      format.html { redirect_to philosophers_path, notice: "Philosopher was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

    # Find a philosopher by its ID
    def set_philosopher
      @philosopher = Philosopher.find(params[:id])
    end

    # Only allow trusted parameters to prevent unwanted data changes
    def philosopher_params
      params.require(:philosopher).permit(:first_name, :last_name, :birth_year, :death_year, :biography)
    end
end
