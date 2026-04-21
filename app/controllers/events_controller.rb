# app/controllers/events_controller.rb
class EventsController < ApplicationController
  before_action :require_clerk_session!

  def index
    @events = Event.upcoming.published.order(:startdate)
    event_ids = @events.map(&:id)
    persisted_counts = Voting::ReadModels::VoteCount.where(event_id: event_ids).index_by(&:event_id)

    @vote_counts = event_ids.each_with_object({}) do |id, result|
      count = persisted_counts[id]
      result[id] = {
        upvotes: count&.upvotes.to_i,
        downvotes: count&.downvotes.to_i
      }
    end
  end
end
