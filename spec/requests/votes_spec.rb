require 'rails_helper'

RSpec.describe "Votes API Authentication", type: :request do
  let(:event) do
    Event.create!(
      title: "Clerk Secured Concert",
      description: "Testing auth flow",
      starts_at: Time.current,
      external_id: "ext_auth_101"
    )
  end

  describe "POST /events/:event_id/votes" do
    context "when request is unauthenticated" do
      it "returns 401 Unauthorized" do
        post "/events/#{event.id}/votes", params: { vote_type: "upvote" }

        expect(response).to have_http_status(:unauthorized)
        json = JSON.parse(response.body)
        expect(json["status"]).to eq("unauthorized")
      end
    end

    context "when request is authenticated with User ID" do
      it "publishes vote and returns 201 Created" do
        post "/events/#{event.id}/votes",
             params: { vote_type: "upvote" },
             headers: { "X-User-Id" => "clerk_user_123" }

        expect(response).to have_http_status(:created)
        json = JSON.parse(response.body)
        expect(json["status"]).to eq("success")
      end
    end
  end
end
