module Voting
  module ReadModels
    class VoteCount < ::ApplicationRecord
      validates :event_id, presence: true, uniqueness: true
    end
  end
end
