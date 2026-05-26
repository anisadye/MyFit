class AddLoggedOnToWorkoutLogExercises < ActiveRecord::Migration[8.0]
  def change
    add_column :workout_log_exercises, :logged_on, :date
  end
end
