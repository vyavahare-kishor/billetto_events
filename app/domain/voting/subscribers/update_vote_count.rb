module Voting
  module Subscribers
    class UpdateVoteCount
      def call(event)
        vote_count = Voting::ReadModels::VoteCount.find_or_create_by!(event_id: event.data.fetch(:event_id))

        if event.is_a?(Voting::Events::EventUpvoted)
          vote_count.increment!(:upvotes)
        elsif event.is_a?(Voting::Events::EventDownvoted)
          vote_count.increment!(:downvotes)
        end
      end
    end
  end
end
