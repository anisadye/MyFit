class CreateWorkoutPlans < ActiveRecord::Migration[8.0]
  def change
    create_table :workout_plans do |t|
      t.string :title
      t.string :difficulty
      t.text :description
      t.integer :estimated_duration_min
      t.boolean :is_public

      t.timestamps
    end
  end
end
