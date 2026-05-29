class MaintenanceRecord < ApplicationRecord
  belongs_to :equipment

  validates :description, presence: true
  validates :performed_at, presence: true
  validate :performed_at_not_in_future

  private

  def performed_at_not_in_future
    if performed_at.present? && performed_at > Time.current
      errors.add(:performed_at, "can't be in the future")
    end
  end
end