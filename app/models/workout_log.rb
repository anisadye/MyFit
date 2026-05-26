# == Schema Information
#
# Table name: workout_logs
#
#  id               :bigint           not null, primary key
#  day_of_workout   :date
#  duration_minutes :integer
#  logged_on        :date
#  notes            :text
#  created_at       :datetime         not null
#  updated_at       :datetime         not null
#  user_id          :integer
#
class WorkoutLog < ApplicationRecord
  belongs_to :user, required: true, class_name: "User", foreign_key: "user_id"
  has_many  :workout_log_exercises, class_name: "WorkoutLogExercise", foreign_key: "workout_log_id", dependent: :destroy
end
