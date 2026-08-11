class Event < ApplicationRecord
  validates :title, presence: true
  validates :external_id, presence: true, uniqueness: true
  validates :starts_at, presence: true
end
