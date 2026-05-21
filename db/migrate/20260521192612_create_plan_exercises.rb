class CreatePlanExercises < ActiveRecord::Migration[8.0]
  def change
    create_table :plan_exercises do |t|
      t.integer :exercise_id
      t.integer :workout_plan_id
      t.integer :sets
      t.integer :reps
      t.integer :day_offset
      t.integer :order_within_workout

      t.timestamps
    end
  end
end
