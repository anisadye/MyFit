class PagesController < ApplicationController
  def home
    if current_user == nil
      redirect_to("/users/sign_in")
    else
      render({ :template => "pages_templates/home" })
    end
  end

  def sign_out_user
    sign_out(:user)
    redirect_to("/users/sign_in")

    return
  end
end
