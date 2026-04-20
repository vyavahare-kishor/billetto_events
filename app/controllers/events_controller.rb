# app/controllers/events_controller.rb
class EventsController < ApplicationController
    before_action :require_clerk_session!

    def index
        Rails.logger.debug "=== Clerk session: #{clerk.session.inspect}"
        Rails.logger.debug "=== Clerk user id: #{current_user_id.inspect}"
        @events = Event.all
    end
end
