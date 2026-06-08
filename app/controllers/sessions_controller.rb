class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(email: params[:email]&.downcase)

    if user&.authenticate(params[:password])
      log_in(user)
      notice = if user.admin?
        "Welcome back, #{user.name}! You are logged in as an administrator."
      else
        "Welcome back, #{user.name}!"
      end
      redirect_to after_login_path_for(user), notice: notice
    else
      flash.now[:alert] = "Invalid email or password."
      render :new, status: :unprocessable_content
    end
  end

  def destroy
    log_out
    redirect_to root_path, notice: "You have been logged out."
  end
end
