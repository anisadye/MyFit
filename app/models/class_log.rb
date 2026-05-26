# == Schema Information
#
# Table name: class_logs
#
#  id            :bigint           not null, primary key
#  date_attended :date
#  notes         :text
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#  class_id      :integer
#  user_id       :integer
#
class ClassLog < ApplicationRecord
  belongs_to :user, required: true, class_name: "User", foreign_key: "user_id"
  belongs_to :fitness_class, required: true, class_name: "FitnessClass", foreign_key: "class_id"
end
