class UserSavedPlansController < ApplicationController
  def my_index
    if current_user == nil
      redirect_to("/users/sign_in")
    else
      matching_user_saved_plans = UserSavedPlan.where({ :user_id => current_user.id })

      @list_of_user_saved_plans = matching_user_saved_plans.order({ :created_at => :desc })

      render({ :template => "user_saved_plan_templates/my_index" })
    end
  end
  
  def create_from_workout_plan
    if current_user == nil
      redirect_to("/users/sign_in")
    else
      the_workout_plan_id = params.fetch("the_workout_plan_id")

      matching_user_saved_plans = UserSavedPlan.where({
        :user_id => current_user.id,
        :workout_plan_id => the_workout_plan_id
      })

      existing_user_saved_plan = matching_user_saved_plans.at(0)

      if existing_user_saved_plan == nil
        the_user_saved_plan = UserSavedPlan.new
        the_user_saved_plan.user_id = current_user.id
        the_user_saved_plan.workout_plan_id = the_workout_plan_id
        the_user_saved_plan.save
      end

      redirect_to("/workout_plans")
    end
  end

  def destroy_from_workout_plan
    if current_user == nil
      redirect_to("/users/sign_in")
    else
      the_workout_plan_id = params.fetch("the_workout_plan_id")

      matching_user_saved_plans = UserSavedPlan.where({
        :user_id => current_user.id,
        :workout_plan_id => the_workout_plan_id
      })

      the_user_saved_plan = matching_user_saved_plans.at(0)

      if the_user_saved_plan != nil
        the_user_saved_plan.destroy
      end

      redirect_to("/workout_plans")
    end
  end
end
