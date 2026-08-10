# app/domain/voting/cast_vote.rb
require_relative "events"

module Voting
  class CastVote
    include ActiveModel::Model

    attr_accessor :event_id, :user_id, :vote_type

    validates :event_id, :user_id, :vote_type, presence: true
    validates :vote_type, inclusion: { in: %w[upvote downvote] }

    def call(event_store = Rails.application.config.event_store)
      return false unless valid?

      event_klass = vote_type == "upvote" ? Voting::EventUpvoted : Voting::EventDownvoted

      event_store.publish(
        event_klass.new(data: { event_id: event_id.to_s, user_id: user_id.to_s }),
        stream_name: "Event$#{event_id}"
      )
      true
    end
  end
end