class UsersController < ApplicationController
  # Find the user before show, edit, update, and destroy
  before_action :set_user, only: %i[show edit update destroy]
  # Require login for all actions except signup
  before_action :require_login, except: [:new, :create]

  # GET /users
  # Show all users (admins) or redirect standard users to their profile
  def index
    if logged_in? && is_administrator?
      @users = User.all
    elsif logged_in?
      # Standard users can only see their own profile
      redirect_to user_path(current_user)
    else
      # Not logged in
      flash[:error] = "You are not authorised to access this resource"
      redirect_to login_path
    end
  end

  # GET /users/:id
  # Show a single user profile
  def show
    # @user is already set by set_user
  end

  # GET /users/new
  # Show signup form for new users
  def new
    @user = User.new
    @user.role_is_admin = false  # ensure standard user signup
  end

  # GET /users/:id/edit
  # Show form to edit user profile
  def edit
    # @user is already set by set_user
  end

  # POST /users
  # Create a new user
  def create
    @user = User.new(user_params)

    respond_to do |format|
      if @user.save
        # Redirect to login page after successful signup
        format.html { redirect_to login_path, notice: "Sign up successful. Please log in." }
        format.json { render :show, status: :created, location: @user }
      else
        # If signup fails, show the signup form again
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /users/:id
  # Update an existing user
  def update
    respond_to do |format|
      if @user.update(user_params)
        format.html { redirect_to @user, notice: "User was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @user }
      else
        # If update fails, show the edit form again
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /users/:id
  # Delete a user
  def destroy
    @user.destroy
    respond_to do |format|
      format.html { redirect_to users_path, notice: "User was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

    # Find user by ID
    def set_user
      @user = User.find(params[:id])
    end

    # Only allow trusted parameters for security
    def user_params
      params.require(:user).permit(
        :first_name,
        :last_name,
        :email_address,
        :password,
        :role_is_admin,
        :status
      )
    end
end
