class AircraftType < ApplicationRecord
  has_many :aircrafts, dependent: :restrict_with_error

  validates :manufacturer, :model, presence: true
  validates :length, :wingspan, presence: true, numericality: { greater_than: 0 }
end
