class Equipment < ApplicationRecord
  belongs_to :category
  has_many :maintenance_records, dependent: :destroy

  validates :name, presence: true
  validates :serial_number, presence: true, uniqueness: true,
            format: { with: /\A[A-Z]{3}-\d{3}\z/, message: "must be in format XXX-NNN (e.g. LAP-001)" }
  validates :status, inclusion: { in: %w[available in_use maintenance],
                                  message: "must be 'available', 'in_use', or 'maintenance'" }
end