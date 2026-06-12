# app/models/registration.rb
class Registration < ApplicationRecord
  belongs_to :user
  belongs_to :event

  validates :user_id, uniqueness: { scope: :event_id, message: "already registered for this event" }
  validate :event_not_full

  private

  def event_not_full
    errors.add(:base, "This event is full") if event&.full?
  end
end
