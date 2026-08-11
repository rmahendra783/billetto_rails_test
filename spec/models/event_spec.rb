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

    it "is invalid without a starts_at date" do
      event = Event.new(title: "Sample Festival", external_id: "ext_101", starts_at: nil)
      expect(event).not_to be_valid
      expect(event.errors[:starts_at]).to include("can't be blank")
    end

    it "is invalid without an external_id" do
      event = Event.new(title: "Sample Festival", starts_at: Time.current, external_id: nil)
      expect(event).not_to be_valid
      expect(event.errors[:external_id]).to include("can't be blank")
    end

    it "enforces uniqueness on external_id" do
      Event.create!(
        title: "Original Event",
        external_id: "unique_ext_1",
        starts_at: Time.current
      )

      duplicate_event = Event.new(
        title: "Duplicate Event",
        external_id: "unique_ext_1",
        starts_at: Time.current
      )

      expect(duplicate_event).not_to be_valid
      expect(duplicate_event.errors[:external_id]).to include("has already been taken")
    end
  end
end
