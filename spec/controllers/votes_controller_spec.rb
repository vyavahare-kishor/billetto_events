require "rails_helper"

RSpec.describe VotesController, type: :controller do
  let(:event) { create(:event) }
  let(:event_store) { Rails.configuration.event_store }

  context "when user is not logged in" do
    it "redirects to sign in" do
      post :create, params: { event_id: event.id, type: "up" }
      expect(response).to redirect_to("/sign-in")
    end

    it "does not record a vote" do
      expect {
        post :create, params: { event_id: event.id, type: "up" }
      }.not_to change {
        event_store.read.stream("Event$#{event.id}").count
      }
    end
  end

  context "when user is logged in" do
    before do
      allow_any_instance_of(ApplicationController).to receive(:current_user_id).and_return("user_123")
      allow_any_instance_of(ApplicationController).to receive(:clerk).and_return(
        double(session: { "sub" => "user_123" }, sign_in_url: "/sign-in")
      )
    end

    it "publishes an EventUpvoted event" do
      post :create, params: { event_id: event.id, type: "up" }
      expect(event_store.read.stream("Event$#{event.id}").count).to eq(1)
    end

    it "publishes an EventDownvoted event" do
      post :create, params: { event_id: event.id, type: "down" }
      last = event_store.read.stream("Event$#{event.id}").last
      expect(last).to be_a(Voting::Events::EventDownvoted)
    end

    it "stores the user_id in the event data" do
      post :create, params: { event_id: event.id, type: "up" }
      last = event_store.read.stream("Event$#{event.id}").last
      expect(last.data[:user_id]).to eq("user_123")
    end

    it "redirects back to events page" do
      post :create, params: { event_id: event.id, type: "up" }
      expect(response).to redirect_to(events_path)
    end
  end
end
