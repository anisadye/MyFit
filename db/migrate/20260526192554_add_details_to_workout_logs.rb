class AddDetailsToWorkoutLogs < ActiveRecord::Migration[8.0]
  def change
    add_column :workout_logs, :logged_on, :date
  end
end
