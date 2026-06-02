# frozen_string_literal: true

class Api::V1::TasksController < ApplicationController
  before_action :set_task, only: %i[show update destroy]

  def index
    tasks = Task.all

    tasks = tasks.where(status: params[:status]) if params[:status].present?

    if params[:from_date].present?
      tasks = tasks.where('scheduled_at >= ?', params[:from_date])
    end

    if params[:to_date].present?
      tasks = tasks.where('scheduled_at <= ?', params[:to_date])
    end

    render json: tasks
  end

  def show
    render json: @task
  end

  def create
    task = Task.new(task_params)

    if task.save
      render json: task, status: :created
    else
      render json: { errors: task.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @task.update(task_params)
      render json: @task
    else
      render json: { errors: @task.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @task.destroy
  end

  private

  def set_task
    @task = Task.find(params[:id])
  end

  def task_params
    params.require(:task).permit(
      :title,
      :description,
      :status,
      :scheduled_at,
      tag_ids: []
    )
  end
end
