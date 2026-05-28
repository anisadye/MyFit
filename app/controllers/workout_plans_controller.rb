class WorkoutPlansController < ApplicationController
  def index
    matching_workout_plans = WorkoutPlan.all

    @list_of_workout_plans = matching_workout_plans.order({ :created_at => :desc })

    render({ :template => "workout_plan_templates/index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_workout_plans = WorkoutPlan.where({ :id => the_id })
    @the_workout_plan = matching_workout_plans.at(0)

    @list_of_exercises = Exercise.all.order({ :name => :asc })

    matching_plan_exercises = PlanExercise.where({ :workout_plan_id => the_id })
    @list_of_plan_exercises = matching_plan_exercises.order({ :day_offset => :asc, :order_within_workout => :asc })

    render({ :template => "workout_plan_templates/show" })
  end

  def edit_form
    the_id = params.fetch("path_id")

    matching_workout_plans = WorkoutPlan.where({ :id => the_id })
    @the_workout_plan = matching_workout_plans.at(0)

    render({ :template => "workout_plan_templates/edit_form" })
  end

  def create_row
    the_workout_plan = WorkoutPlan.new
    the_workout_plan.title = params.fetch("query_title")
    the_workout_plan.description = params.fetch("query_description")
    the_workout_plan.difficulty = params.fetch("query_difficulty")
    the_workout_plan.estimated_duration_min = params.fetch("query_duration_per_day")
    the_workout_plan.total_days = params.fetch("query_total_days")
    the_workout_plan.save

    redirect_to("/workout_plans/#{the_workout_plan.id}")
  end

  def update_row
    the_id = params.fetch("path_id")

    matching_workout_plans = WorkoutPlan.where({ :id => the_id })
    the_workout_plan = matching_workout_plans.at(0)

    the_workout_plan.title = params.fetch("query_title")
    the_workout_plan.description = params.fetch("query_description")
    the_workout_plan.difficulty = params.fetch("query_difficulty")
    the_workout_plan.estimated_duration_min = params.fetch("query_duration_per_day")
    the_workout_plan.total_days = params.fetch("query_total_days")
    the_workout_plan.save

    redirect_to("/workout_plans/#{the_workout_plan.id}")
  end

  def destroy_row
    the_id = params.fetch("path_id")

    matching_workout_plans = WorkoutPlan.where({ :id => the_id })
    the_workout_plan = matching_workout_plans.at(0)

    if the_workout_plan != nil
      matching_user_saved_plans = UserSavedPlan.where({ :workout_plan_id => the_workout_plan.id })
      matching_user_saved_plans.each do |a_user_saved_plan|
        a_user_saved_plan.destroy
      end

      matching_plan_exercises = PlanExercise.where({ :workout_plan_id => the_workout_plan.id })
      matching_plan_exercises.each do |a_plan_exercise|
        a_plan_exercise.destroy
      end

      the_workout_plan.destroy
    end

    redirect_to("/workout_plans")
  end

  def new_form
    render({ :template => "workout_plan_templates/new_form" })
  end

  def new_form_for_workout_plan
    the_workout_plan_id = params.fetch("path_id")

    matching_workout_plans = WorkoutPlan.where({ :id => the_workout_plan_id })
    @the_workout_plan = matching_workout_plans.at(0)

    @list_of_exercises = Exercise.all.order({ :name => :asc })

    render({ :template => "plan_exercise_templates/new_form_for_workout_plan" })
  end

  def create_from_workout_plan
    the_workout_plan_id = params.fetch("path_id")

    the_plan_exercise = PlanExercise.new
    the_plan_exercise.workout_plan_id = the_workout_plan_id
    the_plan_exercise.exercise_id = params.fetch("query_exercise_id")
    the_plan_exercise.sets = params.fetch("query_sets")
    the_plan_exercise.reps = params.fetch("query_reps")
    the_plan_exercise.day_offset = params.fetch("query_day_offset")
    the_plan_exercise.order_within_workout = params.fetch("query_order_within_workout")
    the_plan_exercise.save

    redirect_to("/workout_plans/#{the_workout_plan_id}")
  end
end
