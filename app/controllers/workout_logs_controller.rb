class WorkoutLogsController < ApplicationController
  def my_index
    matching_workout_logs = WorkoutLog.where({ :user_id => current_user.id })

    @list_of_workout_logs = matching_workout_logs.order({ :logged_on => :desc })

    render({ :template => "workout_log_templates/my_index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_workout_logs = WorkoutLog.where({ :id => the_id, :user_id => current_user.id })
    @the_workout_log = matching_workout_logs.at(0)

    matching_workout_log_exercises = WorkoutLogExercise.where({ :workout_log_id => the_id })
    @list_of_workout_log_exercises = matching_workout_log_exercises.order({ :created_at => :asc })

    render({ :template => "workout_log_templates/show" })
  end

  def edit_form
    the_id = params.fetch("path_id")

    matching_workout_logs = WorkoutLog.where({ :id => the_id, :user_id => current_user.id })
    @the_workout_log = matching_workout_logs.at(0)

    render({ :template => "workout_log_templates/edit_form" })
  end

  def update_row
    the_id = params.fetch("path_id")

    matching_workout_logs = WorkoutLog.where({ :id => the_id, :user_id => current_user.id })
    the_workout_log = matching_workout_logs.at(0)

    the_workout_log.duration_minutes = params.fetch("query_duration_minutes")
    the_workout_log.notes = params.fetch("query_notes")
    the_workout_log.save

    redirect_to("/workout_logs/#{the_workout_log.id}")
  end

  def destroy_row
    the_id = params.fetch("path_id")

    matching_workout_logs = WorkoutLog.where({ :id => the_id, :user_id => current_user.id })
    the_workout_log = matching_workout_logs.at(0)

    if the_workout_log != nil
      matching_workout_log_exercises = WorkoutLogExercise.where({ :workout_log_id => the_workout_log.id })
      matching_workout_log_exercises.each do |a_workout_log_exercise|
        a_workout_log_exercise.destroy
      end

      the_workout_log.destroy
    end

    redirect_to("/my_workout_logs")
  end
end
