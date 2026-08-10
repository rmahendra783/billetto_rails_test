class EventsController < ApplicationController
  def index
    # Automatically sync from Billetto if DB is empty
    Billetto::SyncEvents.call if Event.none?

    @events = Event.order(starts_at: :asc)

    render json: {
      status: "success",
      count: @events.count,
      data: @events.as_json(only: [ :id, :external_id, :title, :description, :starts_at, :image_url, :upvotes_count, :downvotes_count ])
    }, status: :ok

    rescue Billetto::Client::ApiError => e
      render json: { status: "error", message: e.message }, status: :bad_gateway
  end

  def show
    @event = Event.find(params[:id])

    render json: {
      status: "success",
      data: @event.as_json(only: [ :id, :external_id, :title, :description, :starts_at, :image_url, :upvotes_count, :downvotes_count ])
    }, status: :ok

    rescue ActiveRecord::RecordNotFound
      render json: { status: "error", message: "Event not found" }, status: :not_found
  end
end
