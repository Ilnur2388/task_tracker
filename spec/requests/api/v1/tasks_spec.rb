require 'swagger_helper'

RSpec.describe 'Tasks API', type: :request do
  path '/api/v1/tasks' do
    get 'Список задач' do
      tags 'Задачи'
      produces 'application/json'

      parameter name: :status, in: :query, required: false, type: :string,
                description: 'Фильтр по статусу'
      parameter name: :from_date, in: :query, required: false, type: :string,
                description: 'Начальная дата'
      parameter name: :to_date, in: :query, required: false, type: :string,
                description: 'Конечная дата'

      response '200', 'Задачи найдены' do
        run_test!
      end
    end

    post 'Создание задачи' do
      tags 'Задачи'
      consumes 'application/json'

      parameter name: :task, in: :body, schema: {
        type: :object,
        properties: {
          task: {
            type: :object,
            properties: {
              title: { type: :string },
              description: { type: :string },
              scheduled_at: { type: :string, format: :date },
              status: { type: :string }
            },
            required: %w[title scheduled_at]
          }
        }
      }

      response '201', 'Задача создана' do
        let(:task) do
          {
            task: {
              title: 'Тестовая задача',
              description: 'Тестовое описание',
              scheduled_at: '2026-06-10'
            }
          }
        end

        run_test!
      end

      response '422', 'Неверный запрос' do
        let(:task) { { task: { title: '' } } }
        run_test!
      end
    end
  end

  path '/api/v1/tasks/{id}' do

    parameter name: :id, in: :path, type: :integer

    get 'Получение информации о задаче' do
      tags 'Задачи'
      produces 'application/json'

      response '200', 'Задача найдена' do
        let(:id) { Task.create(title: 'Тест', scheduled_at: Date.today).id }
        run_test!
      end
    end

    put 'Обновление информации о задаче' do
      tags 'Задачи'
      consumes 'application/json'

      parameter name: :task, in: :body, schema: {
        type: :object,
        properties: {
          task: {
            type: :object,
            properties: {
              title: { type: :string },
              status: { type: :string }
            }
          }
        }
      }

      response '200', 'Задача обновлена' do
        let(:id) { Task.create(title: 'Test', scheduled_at: Date.today).id }
        let(:task) { { task: { title: 'Updated' } } }

        run_test!
      end
    end

    delete 'Удаление задачи' do
      tags 'Задачи'

      response '204', 'Задача удалена' do
        let(:id) { Task.create(title: 'Test', scheduled_at: Date.today).id }
        run_test!
      end
    end
  end
end
