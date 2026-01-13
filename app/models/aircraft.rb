class Aircraft < ApplicationRecord
  belongs_to :aircraft_type
  has_one :hangar_position, dependent: :destroy
  has_one :hangar, through: :hangar_position

  validates :tail_number, presence: true, uniqueness: true
  validates :status, inclusion: { in: %w[planned in_service waiting maintenance] }, allow_blank: true

  broadcasts_refreshes
end
