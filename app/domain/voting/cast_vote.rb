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
      return false if already_voted?(event_store)

      event_klass = vote_type == "upvote" ? Voting::EventUpvoted : Voting::EventDownvoted

      domain_event = event_klass.new(
        data: {
          event_id: event_id.to_s,
          user_id: user_id.to_s
        }
      )

      # Publish event to main Event stream
      event_store.publish(
        domain_event,
        stream_name: "Event$#{event_id}"
      )

      # Link event to User stream for traceability
      event_store.link(
        domain_event.event_id,
        stream_name: "User$#{user_id}"
      )

      true
    end

    private

    def already_voted?(event_store)
      user_stream = "User$#{user_id}"
      user_events = event_store.read.stream(user_stream).to_a

      voted = user_events.any? { |evt| evt.data[:event_id] == event_id.to_s }

      if voted
        errors.add(:base, "User has already voted on this event")
        true
      else
        false
      end
    end
  end
end