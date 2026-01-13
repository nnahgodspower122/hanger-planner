class Hangar < ApplicationRecord
  has_many :hangar_positions, dependent: :destroy
  has_many :aircrafts, through: :hangar_positions

  validates :name, presence: true
  validates :width, :height, presence: true, numericality: { greater_than: 0 }

  broadcasts_refreshes
end
