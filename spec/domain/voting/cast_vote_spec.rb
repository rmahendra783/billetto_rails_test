# spec/domain/voting/cast_vote_spec.rb
require 'rails_helper'

RSpec.describe Voting::CastVote do
  let(:event_store) { Rails.configuration.event_store }

  describe "#call" do
    let(:event) do
      Event.create!(
        title: "Indie Rock Night",
        description: "Music event",
        starts_at: Time.current,
        external_id: "ext_789"
      )
    end

    it "publishes Voting::EventUpvoted to RES and links to User stream" do
      command = described_class.new(
        event_id: event.id.to_s,
        user_id: "user_test_99",
        vote_type: "upvote"
      )

      expect { command.call }.to change {
        event_store.read.stream("Event$#{event.id}").count
      }.by(1)

      expect(event_store.read.stream("User$user_test_99").count).to eq(1)

      event.reload
      expect(event.upvotes_count).to eq(1)
    end

    it "prevents duplicate votes from the same user on the same event" do
      first_vote = described_class.new(
        event_id: event.id.to_s,
        user_id: "user_unique_1",
        vote_type: "upvote"
      )
      expect(first_vote.call).to be true

      second_vote = described_class.new(
        event_id: event.id.to_s,
        user_id: "user_unique_1",
        vote_type: "upvote"
      )
      expect(second_vote.call).to be false
      expect(second_vote.errors[:base]).to include("User has already voted on this event")
    end
  end
end