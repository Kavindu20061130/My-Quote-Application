class SessionsController < ApplicationController

  # GET /login
  # Show the login form
  def new
  end

  # POST /login
  # Handle login form submission
  def create
    # Find user by email address
    user = User.find_by(email_address: params[:email_address])

    # Check if user exists, password is correct, and account is active
    if user && user.authenticate(params[:password]) && user.status.casecmp("active").zero?
      # Store user info in session
      session[:user_id] = user.id
      session[:first_name] = user.first_name
      session[:is_admin] = user.role_is_admin

      # Redirect based on role
      if session[:is_admin]
        redirect_to admin_path, notice: "Logged in successfully!"
      else
        redirect_to userhome_path, notice: "Logged in successfully!"
      end
    else
      # Show error message if login fails
      flash.now[:error] = if user && !user.status.casecmp("active").zero?
                            "Your account is not active. Please contact an administrator."
                          else
                            "Invalid email or password. Please try again."
                          end
      render 'new'
    end
  end

  # DELETE /logout
  # Log the user out by clearing the session
  def destroy
    session[:user_id] = nil
    session[:first_name] = nil
    session[:is_admin] = nil
    redirect_to root_path, notice: "Logged out successfully!"
  end

end
