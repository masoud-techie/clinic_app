class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :trackable

  has_and_belongs_to_many :roles

  # As patient
  has_one :patient_profile, dependent: :destroy

  has_many :appointments_as_patient, class_name: "Appointment",
           foreign_key: "patient_id", dependent: :destroy

  has_many :lab_orders_as_patient, class_name: "LabOrder",
           foreign_key: "patient_id", dependent: :destroy

  # As provider
  has_many :appointments_as_provider, class_name: "Appointment",
           foreign_key: "provider_id", dependent: :destroy
  has_many :lab_orders_as_doctor, class_name: "LabOrder",
           foreign_key: "doctor_id", dependent: :destroy

  # As lab technician
  has_many :lab_reports_as_technician, class_name: "LabReport",
           foreign_key: "lab_technician_id", dependent: :destroy

  # Validations
  validates :email, presence: true, uniqueness: true

  # Soft delete
  scope :active, -> { where(deleted_at: nil) }

  # Role checking methods
  def has_role?(role_name)
    roles.exists?(name: role_name.to_s.titleize)
  end

  def admin?
    has_role?("Admin")
  end

  def receptionist?
    has_role?("Receptionist")
  end

  def doctor?
    has_role?("Doctor")
  end

  def nurse?
    has_role?("Nurse")
  end

  def lab_technician?
    has_role?("Lab Technician")
  end

  def patient?
    has_role?("Patient")
  end

  def staff?
    doctor? || nurse? || lab_technician? || receptionist?
  end

  # Soft delete
  def soft_delete
    update(deleted_at: Time.current)
  end

  def active?
    deleted_at.nil?
  end

  # Display name
  def display_name
    patient_profile&.full_name || email.split("@").first.titleize
  end
end
