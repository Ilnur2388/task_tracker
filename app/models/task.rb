# frozen_string_literal: true

class Task < ApplicationRecord
  HUMAN_STATUSES = {
    'new_task' => 'Новая',
    'in_progress' => 'В работе',
    'done' => 'Выполнена'
  }.freeze

  enum :status, {
    new_task: 0,
    in_progress: 1,
    done: 2
  }, default: :new_task

  has_many :task_tags, dependent: :destroy
  has_many :tags, through: :task_tags
  belongs_to :task_schedule, optional: true

  validates :title, presence: true
  validates :scheduled_at, presence: true
  validates :status, presence: true

  def human_status
    HUMAN_STATUSES[status]
  end
end
