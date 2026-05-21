class ClassLog < ApplicationRecord
  belongs_to :user, required: true, class_name: "User", foreign_key: "user_id"
  belongs_to :class, required: true, class_name: "FitnessClass", foreign_key: "class_id"
end
