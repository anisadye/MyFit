class WorkoutPlansController < ApplicationController
  def index
    matching_workout_plans = WorkoutPlan.all

    @list_of_workout_plans = matching_workout_plans.order({ :created_at => :desc })

    render({ :template => "workout_plan_templates/index" })
  end

  # def show
  #   the_id = params.fetch("path_id")

  #   matching_workout_plans = WorkoutPlan.where({ :id => the_id })

  #   @the_workout_plan = matching_workout_plans.at(0)

  #   render({ :template => "workout_plan_templates/show" })
  # end

  def show
    the_id = params.fetch("path_id")

    matching_workout_plans = WorkoutPlan.where({ :id => the_id })
    @the_workout_plan = matching_workout_plans.at(0)

    matching_plan_exercises = PlanExercise.where({ :workout_plan_id => the_id })
    @list_of_plan_exercises = matching_plan_exercises.order({ :day_offset => :asc, :order_within_workout => :asc })

    render({ :template => "workout_plan_templates/show" })
  end

  def create
    the_workout_plan = WorkoutPlan.new
    the_workout_plan.title = params.fetch("query_title")
    the_workout_plan.difficulty = params.fetch("query_difficulty")
    the_workout_plan.description = params.fetch("query_description")
    the_workout_plan.estimated_duration_min = params.fetch("query_estimated_duration_min")
    the_workout_plan.is_public = params.fetch("query_is_public")

    if the_workout_plan.valid?
      the_workout_plan.save
      redirect_to("/workout_plans", { :notice => "Workout plan created successfully." })
    else
      redirect_to("/workout_plans", { :alert => the_workout_plan.errors.full_messages.to_sentence })
    end
  end

  def update
    the_id = params.fetch("path_id")
    the_workout_plan = WorkoutPlan.where({ :id => the_id }).at(0)

    the_workout_plan.title = params.fetch("query_title")
    the_workout_plan.difficulty = params.fetch("query_difficulty")
    the_workout_plan.description = params.fetch("query_description")
    the_workout_plan.estimated_duration_min = params.fetch("query_estimated_duration_min")
    the_workout_plan.is_public = params.fetch("query_is_public")

    if the_workout_plan.valid?
      the_workout_plan.save
      redirect_to("/workout_plans/#{the_workout_plan.id}", { :notice => "Workout plan updated successfully." } )
    else
      redirect_to("/workout_plans/#{the_workout_plan.id}", { :alert => the_workout_plan.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_id = params.fetch("path_id")
    the_workout_plan = WorkoutPlan.where({ :id => the_id }).at(0)

    the_workout_plan.destroy

    redirect_to("/workout_plans", { :notice => "Workout plan deleted successfully." } )
  end
end
