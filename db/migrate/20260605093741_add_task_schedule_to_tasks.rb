class AddTaskScheduleToTasks < ActiveRecord::Migration[7.2]
  def change
    add_reference :tasks, :task_schedule, foreign_key: true
  end
end
