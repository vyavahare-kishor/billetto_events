class Event < ApplicationRecord
  validates :billetto_id, presence: true, uniqueness: true
  validates :title,       presence: true
  validates :startdate,   presence: true
end
