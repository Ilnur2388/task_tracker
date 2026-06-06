# frozen_string_literal: true

class TaskScheduleCalculate
  GENERATION_DAYS = 30

  def initialize(schedule)
    @schedule = schedule
  end

  def perform
    case schedule.schedule_type.to_sym
    when :daily
      daily_dates
    when :monthly
      monthly_dates
    when :custom_dates
      custom_dates_list
    when :even_days
      even_days
    when :odd_days
      odd_days
    else
      []
    end
  end

  private

  attr_reader :schedule

  def daily_dates
    dates = []
    date = schedule.start_date

    while date <= generation_end_date
      dates << date
      date += recurrence_interval.days
    end

    dates.select { |date| date >= Date.current }
  end

  def monthly_dates
    dates = []
    month = schedule.start_date.beginning_of_month

    while month <= generation_end_date
      if Date.valid_date?(month.year, month.month, schedule.day_of_month)
        dates << Date.new(month.year, month.month, schedule.day_of_month)
      end

      month = month.next_month
    end

    dates
  end

  def custom_dates_list
    schedule.custom_dates.map { |date| Date.parse(date.to_s) }
                         .select { |date| date >= Date.current && date <= generation_end_date }
  end

  def even_days
    date_range.select { |date| date.day.even? }
  end

  def odd_days
    date_range.select { |date| date.day.odd? }
  end

  def generation_end_date
    Date.current + GENERATION_DAYS.days
  end

  def recurrence_interval
    schedule.interval.presence || 1
  end

  def date_range
    Date.current..generation_end_date
  end
end
