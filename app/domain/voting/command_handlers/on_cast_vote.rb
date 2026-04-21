module Voting
  module CommandHandlers
    class OnCastVote
      def call(command)
        event = build_event(command)

        Rails.configuration.event_store.publish(
          event,
          stream_name: "Event$#{command.event_id}"
        )
      end

      private

      def build_event(command)
        event_class = command.type == "up" ? Voting::Events::EventUpvoted : Voting::Events::EventDownvoted
        event_class.new(data: { event_id: command.event_id, user_id: command.user_id })
      end
    end
  end
end
