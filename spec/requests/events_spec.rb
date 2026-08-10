# spec/requests/events_spec.rb
require 'rails_helper'

RSpec.describe "Events API", type: :request do
  describe "GET /events" do
    it "returns http success and lists events" do
      Event.create!(
        title: "Billetto Music Fest",
        description: "Live concert",
        starts_at: Time.current,
        external_id: "ext_123"
      )

      get "/events"

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json["status"]).to eq("success")
      expect(json["data"]).not_to be_empty
    end
  end

  describe "GET /events/:id" do
    it "returns details for a specific event" do
      event = Event.create!(
        title: "Tech Conference 2026",
        description: "Rails Event Store workshop",
        starts_at: Time.current,
        external_id: "ext_456"
      )

      get "/events/#{event.id}"

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json["status"]).to eq("success")
      expect(json["data"]["title"]).to eq("Tech Conference 2026")
    end
  end
end