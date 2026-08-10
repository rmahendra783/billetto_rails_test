class VotesController < ApplicationController
  skip_before_action :verify_authenticity_token, raise: false

  def create
    # Temporary fallback user_id until Clerk middleware is enabled
    user_id = request.headers["X-User-Id"] || params[:user_id] || "test_user_1"

    command = Voting::CastVote.new(
      event_id: params[:event_id],
      user_id: user_id,
      vote_type: params[:vote_type]
    )

    if command.call
      render json: { status: "success", message: "Vote published to RES" }, status: :created
    else
      render json: { status: "error", errors: command.errors.full_messages }, status: :unprocessable_entity
    end
  end
end