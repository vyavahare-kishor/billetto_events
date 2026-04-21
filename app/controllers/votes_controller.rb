class VotesController < ApplicationController
  before_action :require_clerk_session!

  def create
    event = Event.find(params[:event_id])
    event_store = Rails.configuration.event_store

    vote = if params[:type] == "up"
      EventUpvoted.new(data: {
        event_id: event.id,
        user_id: current_user_id
      })
    else
      EventDownvoted.new(data: {
        event_id: event.id,
        user_id: current_user_id
      })
    end

    event_store.publish(vote, stream_name: "Event$#{event.id}")
    redirect_to events_path, notice: "Vote recorded!"
  end
end
