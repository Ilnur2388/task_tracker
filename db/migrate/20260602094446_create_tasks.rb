class CreateTasks < ActiveRecord::Migration[7.2]
  def change
    create_table :tasks do |t|
      t.string :title, null: false
      t.text :description
      t.integer :status, null: false
      t.datetime :scheduled_at, null: false

      t.timestamps
    end

      add_index :tasks, :status
      add_index :tasks, :scheduled_at
  end
end
