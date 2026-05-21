# == Schema Information
#
# Table name: workout_log_exercises
#
#  id              :bigint           not null, primary key
#  completed       :boolean
#  reps            :integer
#  sets            :integer
#  weight_used_lbs :integer
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#  exercise_id     :integer
#  workout_log_id  :integer
#
class WorkoutLogExercise < ApplicationRecord
  belongs_to :exercise, required: true, class_name: "Exercise", foreign_key: "exercise_id"
  belongs_to :workout_log, required: true, class_name: "WorkoutLog", foreign_key: "workout_log_id"
end
