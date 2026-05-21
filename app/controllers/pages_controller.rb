class PagesController < ApplicationController
  def home
    if user_signed_in?
      redirect_to("/workout_plans")
    else
      redirect_to("/users/sign_in")
    end
  end
end
