class Api::V1::TasksController < ApplicationController
  before_action :authorize_request

  def index
    tasks = current_organization.tasks

    grouped = {
      todo: tasks.where(status: :todo).order(:position),
      in_progress: tasks.where(status: :in_progress).order(:position),
      done: tasks.where(status: :done).order(:position)
    }

    render json: grouped
  end

  def create
    project = current_organization.projects.find_by(id: params[:project_id])
    return render json: { error: "Project not found" }, status: :not_found unless project

    task = project.tasks.new(task_params)
    task.user = current_user
    task.organization = current_organization
    task.position = next_position(task.status)

    if task.save
      render json: task, status: :created
    else
      render json: { errors: task.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update_status
    task = current_organization.tasks.find_by(id: params[:id])
    return render json: { error: "Task not found" }, status: :not_found unless task

    task.status = params[:status]
    task.position = next_position(task.status)

    task.save!

    render json: task
  end

  private

  def task_params
    params.permit(:title, :description, :status)
  end

  def next_position(status)
    current_organization.tasks.where(status: status).count + 1
  end
end
