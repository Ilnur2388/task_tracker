class CreateTaskSchedules < ActiveRecord::Migration[7.2]
  def change
    create_table :task_schedules do |t|
      t.string :title, null: false
      t.integer :schedule_type, null: false
      t.date :start_date, null: false
      t.integer :interval
      t.integer :day_of_month

      t.jsonb :custom_dates, default: []

      t.timestamps
    end
  end
end
