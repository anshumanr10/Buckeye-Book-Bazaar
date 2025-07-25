# Author Yunfeng Wang 07/24/2025
class GuestSessionsController < ApplicationController
  def guest_sign_in
    user = User.find_by(email: "guest@osu.edu")
    if user
      sign_in(user)
      redirect_to home_path, notice: "Signed in as Guest."
    else
      redirect_to root_path, alert: "Guest user not found."
    end
  end
end
