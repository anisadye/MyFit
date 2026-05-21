class WorkoutLogExercisesController < ApplicationController
  def index
    matching_workout_log_exercises = WorkoutLogExercise.all

    @list_of_workout_log_exercises = matching_workout_log_exercises.order({ :created_at => :desc })

    render({ :template => "workout_log_exercise_templates/index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_workout_log_exercises = WorkoutLogExercise.where({ :id => the_id })

    @the_workout_log_exercise = matching_workout_log_exercises.at(0)

    render({ :template => "workout_log_exercise_templates/show" })
  end

  def create
    the_workout_log_exercise = WorkoutLogExercise.new
    the_workout_log_exercise.workout_log_id = params.fetch("query_workout_log_id")
    the_workout_log_exercise.exercise_id = params.fetch("query_exercise_id")
    the_workout_log_exercise.weight_used_lbs = params.fetch("query_weight_used_lbs")
    the_workout_log_exercise.reps = params.fetch("query_reps")
    the_workout_log_exercise.sets = params.fetch("query_sets")
    the_workout_log_exercise.completed = params.fetch("query_completed")

    if the_workout_log_exercise.valid?
      the_workout_log_exercise.save
      redirect_to("/workout_log_exercises", { :notice => "Workout log exercise created successfully." })
    else
      redirect_to("/workout_log_exercises", { :alert => the_workout_log_exercise.errors.full_messages.to_sentence })
    end
  end

  def update
    the_id = params.fetch("path_id")
    the_workout_log_exercise = WorkoutLogExercise.where({ :id => the_id }).at(0)

    the_workout_log_exercise.workout_log_id = params.fetch("query_workout_log_id")
    the_workout_log_exercise.exercise_id = params.fetch("query_exercise_id")
    the_workout_log_exercise.weight_used_lbs = params.fetch("query_weight_used_lbs")
    the_workout_log_exercise.reps = params.fetch("query_reps")
    the_workout_log_exercise.sets = params.fetch("query_sets")
    the_workout_log_exercise.completed = params.fetch("query_completed")

    if the_workout_log_exercise.valid?
      the_workout_log_exercise.save
      redirect_to("/workout_log_exercises/#{the_workout_log_exercise.id}", { :notice => "Workout log exercise updated successfully." } )
    else
      redirect_to("/workout_log_exercises/#{the_workout_log_exercise.id}", { :alert => the_workout_log_exercise.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_id = params.fetch("path_id")
    the_workout_log_exercise = WorkoutLogExercise.where({ :id => the_id }).at(0)

    the_workout_log_exercise.destroy

    redirect_to("/workout_log_exercises", { :notice => "Workout log exercise deleted successfully." } )
  end
end
