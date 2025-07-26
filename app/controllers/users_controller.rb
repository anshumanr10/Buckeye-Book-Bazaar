# @author Anshuman Ranjan
class UsersController < ApplicationController
  skip_before_action :authenticate_user!, only: [ :index ]
  def index
    @users = User.all
  end

  def show
    # Conditional in-case someone tries to access another account's information
    if current_user.id != params[:id].to_i
      redirect_to root_path, alert: "Access denied."
    end
    @user = current_user
  end
end
