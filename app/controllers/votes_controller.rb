class VotesController < ApplicationController
  before_action :require_clerk_session!

  def create
    event = Event.find(params[:event_id])
    command = Voting::Commands::CastVote.new(
      event_id: event.id,
      user_id: current_user_id,
      type: params[:type]
    )
    Rails.configuration.command_bus.call(command)
    redirect_to events_path, notice: "Vote recorded!"
  end
end
