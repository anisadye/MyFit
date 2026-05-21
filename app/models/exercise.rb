# == Schema Information
#
# Table name: exercises
#
#  id           :bigint           not null, primary key
#  difficulty   :string
#  equipment    :string
#  instructions :text
#  muscle_group :string
#  name         :string
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#
class Exercise < ApplicationRecord
  has_many  :plan_exercises, class_name: "PlanExercise", foreign_key: "exercise_id", dependent: :destroy
  has_many  :workout_log_exercises, class_name: "WorkoutLogExercise", foreign_key: "exercise_id", dependent: :destroy
end
