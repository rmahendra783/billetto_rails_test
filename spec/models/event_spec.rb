require 'rails_helper'

RSpec.describe Event, type: :model do
  describe "validations" do
    it "is valid with valid attributes" do
      event = Event.new(
        title: "Sample Festival",
        description: "Great music",
        starts_at: Time.current,
        external_id: "ext_100"
      )
      expect(event).to be_valid
    end

    it "is invalid without a title" do
      event = Event.new(description: "No title")
      expect(event).not_to be_valid
      expect(event.errors[:title]).to include("can't be blank")
    end
  end
end
