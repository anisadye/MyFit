# == Schema Information
#
# Table name: fitness_classes
#
#  id           :bigint           not null, primary key
#  category     :string
#  description  :text
#  duration_min :integer
#  instructor   :string
#  title        :string
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#
class FitnessClass < ApplicationRecord
  has_many  :class_logs, class_name: "ClassLog", foreign_key: "class_id", dependent: :destroy
end
