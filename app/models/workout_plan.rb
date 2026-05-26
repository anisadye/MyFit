# == Schema Information
#
# Table name: workout_plans
#
#  id                     :bigint           not null, primary key
#  description            :text
#  difficulty             :string
#  estimated_duration_min :integer
#  is_public              :boolean
#  title                  :string
#  total_days             :integer
#  created_at             :datetime         not null
#  updated_at             :datetime         not null
#
class WorkoutPlan < ApplicationRecord
  has_many  :user_saved_plans, class_name: "UserSavedPlan", foreign_key: "workout_plan_id", dependent: :destroy
  has_many  :plan_exercises, class_name: "PlanExercise", foreign_key: "workout_plan_id", dependent: :destroy
end
