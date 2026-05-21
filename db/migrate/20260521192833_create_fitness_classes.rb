class CreateFitnessClasses < ActiveRecord::Migration[8.0]
  def change
    create_table :fitness_classes do |t|
      t.string :title
      t.string :instructor
      t.text :description
      t.string :category
      t.integer :duration_min

      t.timestamps
    end
  end
end
