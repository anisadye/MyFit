class CreateExercises < ActiveRecord::Migration[8.0]
  def change
    create_table :exercises do |t|
      t.string :name
      t.string :muscle_group
      t.string :equipment
      t.string :difficulty
      t.text :instructions

      t.timestamps
    end
  end
end
