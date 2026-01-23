class Role < ApplicationRecord
  has_and_belongs_to_many :users

  validates :name, presence: true, uniqueness: true

  # Predefined roles
  ROLES = %w[Admin Receptionist Doctor Nurse Lab\ Technician Patient].freeze

  # Seed data helper
  def self.seed_roles
    ROLES.each do |role_name|
      find_or_create_by(name: role_name)
    end
  end
end
