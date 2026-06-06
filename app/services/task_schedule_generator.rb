# frozen_string_literal: true

class TaskScheduleGenerator
  def initialize(task_schedule)
    @task_schedule = task_schedule
  end

  def perform
    task_schedule.schedule_dates.each do |date|
      create_task(date)
    end
  end

  private

  attr_reader :task_schedule

  def create_task(date)
    task_schedule.tasks.find_or_create_by!(scheduled_at: date) do |task|
      task.title = task_schedule.title
      task.status = :new_task
    end
  end
end
