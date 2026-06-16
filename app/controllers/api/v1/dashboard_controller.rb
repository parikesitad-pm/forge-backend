class Api::V1::DashboardController < ApplicationController
  before_action :authorize_request

  def index
    render json: {
      message: "Welcome #{current_user.email} to the Dashboard API"
    }
  end
end
