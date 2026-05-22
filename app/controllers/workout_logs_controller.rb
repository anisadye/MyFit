class WorkoutLogsController < ApplicationController
  def index
    matching_workout_logs = WorkoutLog.all

    @list_of_workout_logs = matching_workout_logs.order({ :created_at => :desc })

    render({ :template => "workout_log_templates/index" })
  end

  def my_index
    the_user_id = current_user.id

    matching_workout_logs = WorkoutLog.where({ :user_id => the_user_id })

    @list_of_workout_logs = matching_workout_logs.order({ :created_at => :desc })
    
    render({ :template => "workout_log_templates/my_index" })
  end 

  def show
    the_id = params.fetch("path_id")

    matching_workout_logs = WorkoutLog.where({ :id => the_id })

    @the_workout_log = matching_workout_logs.at(0)

    render({ :template => "workout_log_templates/show" })
  end

  def create
    the_workout_log = WorkoutLog.new
    the_workout_log.user_id = params.fetch("query_user_id")
    the_workout_log.day_of_workout = params.fetch("query_day_of_workout")
    the_workout_log.duration_minutes = params.fetch("query_duration_minutes")
    the_workout_log.notes = params.fetch("query_notes")

    if the_workout_log.valid?
      the_workout_log.save
      redirect_to("/workout_logs", { :notice => "Workout log created successfully." })
    else
      redirect_to("/workout_logs", { :alert => the_workout_log.errors.full_messages.to_sentence })
    end
  end

  def update
    the_id = params.fetch("path_id")
    the_workout_log = WorkoutLog.where({ :id => the_id }).at(0)

    the_workout_log.user_id = params.fetch("query_user_id")
    the_workout_log.day_of_workout = params.fetch("query_day_of_workout")
    the_workout_log.duration_minutes = params.fetch("query_duration_minutes")
    the_workout_log.notes = params.fetch("query_notes")

    if the_workout_log.valid?
      the_workout_log.save
      redirect_to("/workout_logs/#{the_workout_log.id}", { :notice => "Workout log updated successfully." } )
    else
      redirect_to("/workout_logs/#{the_workout_log.id}", { :alert => the_workout_log.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_id = params.fetch("path_id")
    the_workout_log = WorkoutLog.where({ :id => the_id }).at(0)

    the_workout_log.destroy

    redirect_to("/workout_logs", { :notice => "Workout log deleted successfully." } )
  end
end
