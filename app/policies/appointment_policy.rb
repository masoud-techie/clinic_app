class AppointmentPolicy < ApplicationPolicy
  def index?
    true # Everyone can view appointments (filtered by scope)
  end

  def show?
    user.receptionist? ||
    user.doctor? ||
    user.nurse? ||
    user.lab_technician? ||
    (user.patient? && record.patient_id == user.id)
  end

  def create?
    user.receptionist? || user.patient?
  end

  def update?
    user.receptionist? ||
    (user.patient? && record.patient_id == user.id && record.scheduled?)
  end

  def destroy?
    user.receptionist? ||
    (user.patient? && record.patient_id == user.id && record.scheduled?)
  end

  def check_in?
    user.receptionist?
  end

  class Scope < Scope
    def resolve
      if user.admin?
        scope.none # Admins cannot see appointments
      elsif user.receptionist?
        scope.all
      elsif user.doctor? || user.nurse? || user.lab_technician?
        scope.where(provider_id: user.id)
             .or(scope.where(patient_id: user.id))
      elsif user.patient?
        scope.where(patient_id: user.id)
      else
        scope.none
      end
    end
  end
end
