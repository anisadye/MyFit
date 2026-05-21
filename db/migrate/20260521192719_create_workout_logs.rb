class CreateWorkoutLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :workout_logs do |t|
      t.integer :user_id
      t.date :day_of_workout
      t.integer :duration_minutes
      t.text :notes

      t.timestamps
    end
  end
end
