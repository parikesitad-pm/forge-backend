class Api::V1::ProjectsController < ApplicationController
  before_action :authorize_request

  def index
    projects = current_organization.projects
    render json: projects
  end

  def create
    project = current_organization.projects.new(project_params)

    if project.save
      render json: project, status: :created
    else
      render json: { errors: project.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def project_params
    params.permit(:name)
  end
end
