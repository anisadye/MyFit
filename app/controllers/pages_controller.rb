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

  def update_account_names
    the_user = current_user

    the_user.first_name = params.fetch("query_first_name")
    the_user.last_name = params.fetch("query_last_name")
    the_user.save

    redirect_to("/users/edit")
  end
end
