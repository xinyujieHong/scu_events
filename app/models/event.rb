# app/models/event.rb
class Event < ApplicationRecord
  belongs_to :user
  belongs_to :category, optional: true
  has_many :registrations, dependent: :destroy
  has_many :attendees, through: :registrations, source: :user
  has_many :comments, dependent: :destroy

  validates :title, presence: true
  validates :start_time, presence: true
  validates :capacity, numericality: { greater_than: 0, allow_nil: true }

  scope :upcoming, -> { order(:start_time) }
  scope :by_category, ->(cat_id) { where(category_id: cat_id) if cat_id.present? }
  scope :by_date, ->(date) { where("DATE(start_time) = ?", date) if date.present? }
  scope :search, ->(q) { where("title LIKE ? OR description LIKE ?", "%#{q}%", "%#{q}%") if q.present? }

  def full?
    capacity.present? && registrations.count >= capacity
  end

  def spots_left
    return nil unless capacity
    capacity - registrations.count
  end
end
