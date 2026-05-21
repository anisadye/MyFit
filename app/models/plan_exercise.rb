# == Schema Information
#
# Table name: plan_exercises
#
#  id                   :bigint           not null, primary key
#  day_offset           :integer
#  order_within_workout :integer
#  reps                 :integer
#  sets                 :integer
#  created_at           :datetime         not null
#  updated_at           :datetime         not null
#  exercise_id          :integer
#  workout_plan_id      :integer
#
class PlanExercise < ApplicationRecord
  belongs_to :workout_plan, required: true, class_name: "WorkoutPlan", foreign_key: "workout_plan_id"
  belongs_to :exercise, required: true, class_name: "Exercise", foreign_key: "exercise_id"
end
