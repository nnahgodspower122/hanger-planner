class HangarPosition < ApplicationRecord
  belongs_to :hangar
  belongs_to :aircraft

  validates :x, :y, presence: true, numericality: true
  validates :rotation, numericality: true, allow_nil: true
  validates :aircraft_id, uniqueness: { scope: :hangar_id, message: "already has a position in this hangar" }
  validate :end_date_after_start_date

  broadcasts_to ->(position) { [position.hangar, "positions"] }, inserts_by: :prepend

  private

  def end_date_after_start_date
    return if end_date.blank? || start_date.blank?

    if end_date < start_date
      errors.add(:end_date, "must be after start date")
    end
  end
end
