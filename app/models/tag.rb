# frozen_string_literal: true

class Tag < ApplicationRecord
  SYSTEM_TAGS = %w[отчетность операции звонок].freeze

  before_destroy :cancel_destroy_tag
  validate :cancel_rename_tag

  has_many :task_tags, dependent: :destroy
  has_many :tasks, through: :task_tags

  private

  def cancel_destroy_tag
    if SYSTEM_TAGS.include?(name)
      errors.add(:base, 'Системный тег нельзя удалить')
      throw(:abort)
    end
  end

  def cancel_rename_tag
    return unless name_changed?
    return unless SYSTEM_TAGS.include?(name_was)

    errors.add(:name, 'Системный тег нельзя переименовать')
  end
end
