class CreateUserSavedPlans < ActiveRecord::Migration[8.0]
  def change
    create_table :user_saved_plans do |t|
      t.integer :user_id
      t.integer :workout_plan_id

      t.timestamps
    end
  end
end
