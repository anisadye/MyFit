# == Schema Information
#
# Table name: user_saved_plans
#
#  id              :bigint           not null, primary key
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#  user_id         :integer
#  workout_plan_id :integer
#
class UserSavedPlan < ApplicationRecord
  belongs_to :user, required: true, class_name: "User", foreign_key: "user_id"
  belongs_to :workout_plan, required: true, class_name: "WorkoutPlan", foreign_key: "workout_plan_id"
end
