module Voting
  module Commands
    CastVote = Data.define(:event_id, :user_id, :type)
  end
end
