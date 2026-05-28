class PlanExercisesController < ApplicationController
  def index
    matching_plan_exercises = PlanExercise.all

    @list_of_plan_exercises = matching_plan_exercises.order({ :created_at => :desc })

    render({ :template => "plan_exercise_templates/index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_plan_exercises = PlanExercise.where({ :id => the_id })

    @the_plan_exercise = matching_plan_exercises.at(0)

    render({ :template => "plan_exercise_templates/show" })
  end

  def create
    the_plan_exercise = PlanExercise.new
    the_plan_exercise.exercise_id = params.fetch("query_exercise_id")
    the_plan_exercise.workout_plan_id = params.fetch("query_workout_plan_id")
    the_plan_exercise.sets = params.fetch("query_sets")
    the_plan_exercise.reps = params.fetch("query_reps")
    the_plan_exercise.day_offset = params.fetch("query_day_offset")
    the_plan_exercise.order_within_workout = params.fetch("query_order_within_workout")

    if the_plan_exercise.valid?
      the_plan_exercise.save
      redirect_to("/plan_exercises", { :notice => "Plan exercise created successfully." })
    else
      redirect_to("/plan_exercises", { :alert => the_plan_exercise.errors.full_messages.to_sentence })
    end
  end

  def update
    the_id = params.fetch("path_id")
    the_plan_exercise = PlanExercise.where({ :id => the_id }).at(0)

    the_plan_exercise.exercise_id = params.fetch("query_exercise_id")
    the_plan_exercise.workout_plan_id = params.fetch("query_workout_plan_id")
    the_plan_exercise.sets = params.fetch("query_sets")
    the_plan_exercise.reps = params.fetch("query_reps")
    the_plan_exercise.day_offset = params.fetch("query_day_offset")
    the_plan_exercise.order_within_workout = params.fetch("query_order_within_workout")

    if the_plan_exercise.valid?
      the_plan_exercise.save
      redirect_to("/plan_exercises/#{the_plan_exercise.id}", { :notice => "Plan exercise updated successfully." } )
    else
      redirect_to("/plan_exercises/#{the_plan_exercise.id}", { :alert => the_plan_exercise.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_id = params.fetch("path_id")
    the_plan_exercise = PlanExercise.where({ :id => the_id }).at(0)

    the_plan_exercise.destroy

    redirect_to("/plan_exercises", { :notice => "Plan exercise deleted successfully." } )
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

  def new_form_for_workout_plan
    the_workout_plan_id = params.fetch("path_id")

    matching_workout_plans = WorkoutPlan.where({ :id => the_workout_plan_id })
    @the_workout_plan = matching_workout_plans.at(0)

    @list_of_exercises = Exercise.all.order({ :name => :asc })

    render({ :template => "plan_exercise_templates/new_form_for_workout_plan" })
  end

  def edit_form
    the_id = params.fetch("path_id")

    matching_plan_exercises = PlanExercise.where({ :id => the_id })
    @the_plan_exercise = matching_plan_exercises.at(0)

    @list_of_exercises = Exercise.all.order({ :name => :asc })

    render({ :template => "plan_exercise_templates/edit_form" })
  end

  def update_row
    the_id = params.fetch("path_id")

    matching_plan_exercises = PlanExercise.where({ :id => the_id })
    the_plan_exercise = matching_plan_exercises.at(0)

    the_plan_exercise.exercise_id = params.fetch("query_exercise_id")
    the_plan_exercise.sets = params.fetch("query_sets")
    the_plan_exercise.reps = params.fetch("query_reps")
    the_plan_exercise.day_offset = params.fetch("query_day_offset")
    the_plan_exercise.order_within_workout = params.fetch("query_order_within_workout")
    the_plan_exercise.save

    redirect_to("/workout_plans/#{the_plan_exercise.workout_plan_id}")
  end

  def destroy_row
    the_id = params.fetch("path_id")

    matching_plan_exercises = PlanExercise.where({ :id => the_id })
    the_plan_exercise = matching_plan_exercises.at(0)

    the_workout_plan_id = the_plan_exercise.workout_plan_id
    the_plan_exercise.destroy

    redirect_to("/workout_plans/#{the_workout_plan_id}")
  end
end
