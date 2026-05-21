class CreateClassLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :class_logs do |t|
      t.integer :user_id
      t.integer :class_id
      t.date :date_attended
      t.text :notes

      t.timestamps
    end
  end
end
