module Voting
  class VoteCounterProjector
    def call(event)
      event_data = event.data
      event_record = Event.find_by(id: event_data[:event_id])
      return unless event_record

      case event
      when Voting::EventUpvoted
        event_record.increment!(:upvotes_count)
      when Voting::EventDownvoted
        event_record.increment!(:downvotes_count)
      end
    end
  end
end
