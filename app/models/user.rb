# == Schema Information
#
# Table name: users
#
#  id            :bigint           not null, primary key
#  email         :string
#  name          :string
#  password_hash :string
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#
class User < ApplicationRecord
  has_many  :user_saved_plans, class_name: "UserSavedPlan", foreign_key: "user_id", dependent: :destroy
  has_many  :workout_logs, class_name: "WorkoutLog", foreign_key: "user_id", dependent: :destroy
  has_many  :class_logs, class_name: "ClassLog", foreign_key: "user_id", dependent: :destroy
end
