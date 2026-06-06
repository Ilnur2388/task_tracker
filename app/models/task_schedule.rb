# frozen_string_literal: true

class TaskSchedule < ApplicationRecord
  HUMAN_SCHEDULE_TYPES = {
    'daily' => 'Каждый n-й день',
    'monthly' => 'Каждое число месяца',
    'custom_dates' => 'Конкретные даты',
    'even_days' => 'Четные дни месяца',
    'odd_days' => 'Нечетные дни месяца'
  }.freeze

  enum :schedule_type, {
    daily: 0,
    monthly: 1,
    custom_dates: 2,
    even_days: 3,
    odd_days: 4
  }

  has_many :tasks, dependent: :destroy

  validates :title, :schedule_type, :start_date, presence: true

  def human_schedule_type
    HUMAN_SCHEDULE_TYPES[schedule_type]
  end

  def scheduled_dates
    TaskScheduleCalculate.new(self).perform
  end
end
