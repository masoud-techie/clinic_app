class Appointment < ApplicationRecord
  belongs_to :provider, class_name: "User"
  belongs_to :patient, class_name: "User"

  # Enums
  enum status: {
    scheduled: "scheduled",
    checked_in: "checked_in",
    completed: "completed",
    canceled: "canceled",
    no_show: "no_show"
  }

  enum appointment_type: {
    consultation: "consultation",
    lab_test: "lab_test",
    follow_up: "follow_up"
  }

  # Validations
  validates :appointment_date, presence: true
  validates :status, presence: true
  validates :appointment_type, presence: true
  validate :no_double_booking
  validate :within_office_hours
  validate :future_date_for_new_appointments

  # Scopes
  scope :upcoming, -> { where("appointment_date > ?", Time.current).order(:appointment_date) }
  scope :past, -> { where("appointment_date <= ?", Time.current).order(appointment_date: :desc) }
  scope :today, -> { where(appointment_date: Time.current.beginning_of_day..Time.current.end_of_day) }
  scope :by_status, ->(status) { where(status: status) }

  private

  def no_double_booking
    return unless appointment_date.present? && provider.present?

    overlapping = Appointment.where(provider: provider)
                             .where.not(id: id)
                             .where.not(status: [ :canceled, :no_show ])
                             .where("appointment_date BETWEEN ? AND ?",
                                    appointment_date - 30.minutes,
                                    appointment_date + 30.minutes)

    errors.add(:appointment_date, "conflicts with existing appointment") if overlapping.exists?
  end

  def within_office_hours
    return unless appointment_date.present?

    hour = appointment_date.hour
    day_of_week = appointment_date.wday

    # Monday-Friday: 8 AM - 5 PM, Saturday: 9 AM - 1 PM
    if day_of_week == 0 # Sunday
      errors.add(:appointment_date, "clinic is closed on Sundays")
    elsif day_of_week == 6 # Saturday
      errors.add(:appointment_date, "must be between 9 AM and 1 PM on Saturdays") unless hour.between?(9, 12)
    else # Weekdays
      errors.add(:appointment_date, "must be between 8 AM and 5 PM") unless hour.between?(8, 16)
    end
  end

  def future_date_for_new_appointments
    return unless new_record? && appointment_date.present?

    errors.add(:appointment_date, "must be in the future") if appointment_date < Time.current
  end
end
