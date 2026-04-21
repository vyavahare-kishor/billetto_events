# app/controllers/events_controller.rb
class EventsController < ApplicationController
  before_action :require_clerk_session!

  def index
    @events = Event.upcoming.published.order(:startdate)
    event_store = Rails.configuration.event_store
    event_ids = @events.map(&:id)

    all_votes = event_store.read
      .of_type([ EventUpvoted, EventDownvoted ])
      .to_a
      .select { |e| event_ids.include?(e.data[:event_id]) }

    @vote_counts = event_ids.each_with_object({}) do |id, result|
      votes_for_event = all_votes.select { |e| e.data[:event_id] == id }
      result[id] = {
        upvotes:   votes_for_event.count { |e| e.is_a?(EventUpvoted) },
        downvotes: votes_for_event.count { |e| e.is_a?(EventDownvoted) }
      }
    end
  end
end
