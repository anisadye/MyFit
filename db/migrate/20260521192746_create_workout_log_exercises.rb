class CreateWorkoutLogExercises < ActiveRecord::Migration[8.0]
  def change
    create_table :workout_log_exercises do |t|
      t.integer :workout_log_id
      t.integer :exercise_id
      t.integer :weight_used_lbs
      t.integer :reps
      t.integer :sets
      t.boolean :completed

      t.timestamps
    end
  end
end
