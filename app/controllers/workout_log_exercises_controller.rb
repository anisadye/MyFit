class WorkoutLogExercisesController < ApplicationController
  def my_index
    matching_workout_logs = WorkoutLog.where({ :user_id => current_user.id })

    the_workout_log_ids = []

    matching_workout_logs.each do |a_workout_log|
      the_workout_log_ids.push(a_workout_log.id)
    end

    matching_workout_log_exercises = WorkoutLogExercise.where({ :workout_log_id => the_workout_log_ids })

    @list_of_workout_log_exercises = matching_workout_log_exercises.order({ :created_at => :desc })

    render({ :template => "workout_log_exercise_templates/my_index" })
  end

  def new_form
    @list_of_workout_logs = WorkoutLog.where({ :user_id => current_user.id }).order({ :created_at => :desc })
    @list_of_exercises = Exercise.all.order({ :created_at => :desc })

    render({ :template => "workout_log_exercise_templates/new_form" })
  end

  def create_row
    the_logged_on = params.fetch("query_logged_on")

    matching_workout_logs = WorkoutLog.where({ :user_id => current_user.id, :logged_on => the_logged_on })
    the_workout_log = matching_workout_logs.at(0)

    if the_workout_log == nil
      the_workout_log = WorkoutLog.new
      the_workout_log.user_id = current_user.id
      the_workout_log.logged_on = the_logged_on
      the_workout_log.save
    end

    the_workout_log_exercise = WorkoutLogExercise.new
    the_workout_log_exercise.workout_log_id = the_workout_log.id
    the_workout_log_exercise.exercise_id = params.fetch("query_exercise_id")
    the_workout_log_exercise.logged_on = the_logged_on
    the_workout_log_exercise.log_day = params.fetch("query_log_day")
    the_workout_log_exercise.weight_used = params.fetch("query_weight_used")
    the_workout_log_exercise.reps = params.fetch("query_reps")
    the_workout_log_exercise.sets = params.fetch("query_sets")
    the_workout_log_exercise.distance = params.fetch("query_distance")
    the_workout_log_exercise.speed = params.fetch("query_speed")
    the_workout_log_exercise.calories_burned = params.fetch("query_calories_burned")
    the_workout_log_exercise.save

    redirect_to("/my_workout_logs")
  end

  def show
    the_id = params.fetch("path_id")

    matching_workout_log_exercises = WorkoutLogExercise.where({ :id => the_id })
    @the_workout_log_exercise = matching_workout_log_exercises.at(0)

    render({ :template => "workout_log_exercise_templates/show" })
  end

  def edit_form
    the_id = params.fetch("path_id")

    matching_workout_log_exercises = WorkoutLogExercise.where({ :id => the_id })
    @the_workout_log_exercise = matching_workout_log_exercises.at(0)

    @list_of_workout_logs = WorkoutLog.where({ :user_id => current_user.id }).order({ :created_at => :desc })
    @list_of_exercises = Exercise.all.order({ :created_at => :desc })

    render({ :template => "workout_log_exercise_templates/edit_form" })
  end

  def update_row
    the_id = params.fetch("path_id")

    matching_workout_log_exercises = WorkoutLogExercise.where({ :id => the_id })
    the_workout_log_exercise = matching_workout_log_exercises.at(0)

    the_workout_log_exercise.workout_log_id = params.fetch("query_workout_log_id")
    the_workout_log_exercise.exercise_id = params.fetch("query_exercise_id")
    the_workout_log_exercise.log_day = params.fetch("query_log_day")
    the_workout_log_exercise.weight_used = params.fetch("query_weight_used")
    the_workout_log_exercise.reps = params.fetch("query_reps")
    the_workout_log_exercise.sets = params.fetch("query_sets")
    the_workout_log_exercise.distance = params.fetch("query_distance")
    the_workout_log_exercise.speed = params.fetch("query_speed")
    the_workout_log_exercise.calories_burned = params.fetch("query_calories_burned")

    the_workout_log_exercise.save

    redirect_to("/workout_log_exercises/#{the_workout_log_exercise.id}")
  end

  def destroy_row
    the_id = params.fetch("path_id")

    matching_workout_log_exercises = WorkoutLogExercise.where({ :id => the_id })
    the_workout_log_exercise = matching_workout_log_exercises.at(0)

    the_workout_log_exercise.destroy

    redirect_to("/my_workout_log_exercises")
  end
end
