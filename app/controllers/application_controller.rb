class ApplicationController < ActionController::API
  attr_reader :current_user

  def authorize_request
    header = request.headers["Authorization"]

    unless header
      render json: { error: "Missing token" }, status: :unauthorized
      return
    end

    token = header.split(" ").last

    begin
      decoded = JsonWebToken.decode(token)

      unless decoded
        render json: { error: "Invalid token" }, status: :unauthorized
        return
      end

      @current_user = User.find(decoded[:user_id])
    rescue ActiveRecord::RecordNotFound
      render json: { error: "User not found" }, status: :unauthorized
    rescue JWT::DecodeError
      render json: { error: "Invalid token" }, status: :unauthorized
    end
  end
end