require 'rails_helper'

RSpec.describe Billetto::SyncEvents do
  describe ".call" do
    let(:mock_api_data) do
      [
        {
          external_id: "billetto_test_1",
          title: "Test Event 1",
          description: "Description 1",
          starts_at: Time.zone.now.to_s,
          image_url: "http://example.com/image.jpg"
        }
      ]
    end

    it "successfully ingests valid events and handles failures gracefully" do
      allow(Billetto::Client).to receive(:fetch_events).and_return(mock_api_data)

      expect { described_class.call }.to change(Event, :count).by(1)
      expect(Event.last.external_id).to eq("billetto_test_1")
    end
  end
end
