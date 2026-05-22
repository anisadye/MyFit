class UserSavedPlansController < ApplicationController
  def index
    matching_user_saved_plans = UserSavedPlan.all

    @list_of_user_saved_plans = matching_user_saved_plans.order({ :created_at => :desc })

    render({ :template => "user_saved_plan_templates/index" })
  end

  def my_index
    the_user_id = current_user.id

    matching_user_saved_plans = UserSavedPlan.where({ :user_id => the_user_id })

    @list_of_user_saved_plans = matching_user_saved_plans.order({ :created_at => :desc })

    render({ :template => "user_saved_plan_templates/my_index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_user_saved_plans = UserSavedPlan.where({ :id => the_id })

    @the_user_saved_plan = matching_user_saved_plans.at(0)

    render({ :template => "user_saved_plan_templates/show" })
  end

  def create
    the_user_saved_plan = UserSavedPlan.new
    the_user_saved_plan.user_id = params.fetch("query_user_id")
    the_user_saved_plan.workout_plan_id = params.fetch("query_workout_plan_id")

    if the_user_saved_plan.valid?
      the_user_saved_plan.save
      redirect_to("/user_saved_plans", { :notice => "User saved plan created successfully." })
    else
      redirect_to("/user_saved_plans", { :alert => the_user_saved_plan.errors.full_messages.to_sentence })
    end
  end

  def update
    the_id = params.fetch("path_id")
    the_user_saved_plan = UserSavedPlan.where({ :id => the_id }).at(0)

    the_user_saved_plan.user_id = params.fetch("query_user_id")
    the_user_saved_plan.workout_plan_id = params.fetch("query_workout_plan_id")

    if the_user_saved_plan.valid?
      the_user_saved_plan.save
      redirect_to("/user_saved_plans/#{the_user_saved_plan.id}", { :notice => "User saved plan updated successfully." } )
    else
      redirect_to("/user_saved_plans/#{the_user_saved_plan.id}", { :alert => the_user_saved_plan.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_id = params.fetch("path_id")
    the_user_saved_plan = UserSavedPlan.where({ :id => the_id }).at(0)

    the_user_saved_plan.destroy

    redirect_to("/user_saved_plans", { :notice => "User saved plan deleted successfully." } )
  end

  def create_from_workout_plan
    if current_user == nil
      redirect_to("/users/sign_in")
    else
      the_workout_plan_id = params.fetch("the_workout_plan_id")

      matching_user_saved_plans = UserSavedPlan.where({ :user_id => current_user.id, :workout_plan_id => the_workout_plan_id })
      existing_user_saved_plan = matching_user_saved_plans.at(0)

      if existing_user_saved_plan == nil
        the_user_saved_plan = UserSavedPlan.new
        the_user_saved_plan.user_id = current_user.id
        the_user_saved_plan.workout_plan_id = the_workout_plan_id
        the_user_saved_plan.save
      end

      redirect_to("/my_saved_plans")
    end
  end

  def destroy_from_workout_plan
    if current_user == nil
      redirect_to("/users/sign_in")
    else
      the_workout_plan_id = params.fetch("the_workout_plan_id")

      matching_user_saved_plans = UserSavedPlan.where({ :user_id => current_user.id, :workout_plan_id => the_workout_plan_id })
      the_user_saved_plan = matching_user_saved_plans.at(0)

      if the_user_saved_plan != nil
        the_user_saved_plan.destroy
      end

      redirect_to("/my_saved_plans")
    end
  end
end
