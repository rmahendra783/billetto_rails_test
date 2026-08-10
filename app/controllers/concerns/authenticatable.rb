module Authenticatable
  extend ActiveSupport::Concern

  included do
    before_action :authenticate_user!
  end

  private

  def authenticate_user!
    @current_user_id = Clerk::Authenticator.authenticate(request)

    unless @current_user_id
      render json: {
        status: "unauthorized",
        message: "Authentication required. Please provide a valid Bearer token."
      }, status: :unauthorized
    end
  end

  def current_user_id
    @current_user_id
  end
end
