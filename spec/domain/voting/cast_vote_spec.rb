# spec/domain/voting/cast_vote_spec.rb
require 'rails_helper'

RSpec.describe Voting::CastVote do
  let(:event_store) { Rails.configuration.event_store }

  describe "#call" do
    it "publishes Voting::EventUpvoted to RES and increments upvotes_count" do
      event = Event.create!(
        title: "Indie Rock Night",
        description: "Music event",
        starts_at: Time.current,
        external_id: "ext_789"
      )

      command = described_class.new(
        event_id: event.id.to_s,
        user_id: "user_test_99",
        vote_type: "upvote"
      )

      expect { command.call }.to change {
        event_store.read.stream("Event$#{event.id}").count
      }.by(1)

      event.reload
      expect(event.upvotes_count).to eq(1)
    end
  end
end