class Event < ApplicationRecord
  validates :billetto_id, presence: true, uniqueness: true
  validates :title,       presence: true
  validates :startdate,   presence: true

  scope :upcoming, -> { where("startdate >= ?", Time.current).order(:startdate) }
  scope :published, -> { where(state: "published") }
end
