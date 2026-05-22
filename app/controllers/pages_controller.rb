class PagesController < ApplicationController
  def home
    if current_user == nil
      redirect_to("/users/sign_in")
    else
      render({ :template => "pages_templates/home" })
    end
  end
end
