class AddLoggingFieldsToWorkoutLogExercises < ActiveRecord::Migration[8.0]
  def change
    add_column :workout_log_exercises, :log_day, :integer
    add_column :workout_log_exercises, :weight_used, :decimal
    add_column :workout_log_exercises, :distance, :decimal
    add_column :workout_log_exercises, :speed, :decimal
    add_column :workout_log_exercises, :calories_burned, :integer
  end
end
