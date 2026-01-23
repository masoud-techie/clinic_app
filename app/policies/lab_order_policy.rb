# app/policies/lab_order_policy.rb
class LabOrderPolicy < ApplicationPolicy
  def index?
    user.doctor? || user.nurse? || user.lab_technician? || user.patient?
  end

  def show?
    user.doctor? ||
    user.nurse? ||
    user.lab_technician? ||
    (user.patient? && record.patient_id == user.id)
  end

  def create?
    user.doctor?
  end

  def update?
    user.doctor? && record.doctor_id == user.id
  end

  def destroy?
    false
  end

  class Scope < Scope
    def resolve
      if user.doctor?
        scope.where(doctor_id: user.id)
      elsif user.nurse?
        scope.all
      elsif user.lab_technician?
        scope.all
      elsif user.patient?
        scope.where(patient_id: user.id)
      else
        scope.none
      end
    end
  end
end

# app/policies/lab_report_policy.rb
class LabReportPolicy < ApplicationPolicy
  def index?
    user.doctor? || user.nurse? || user.lab_technician? || user.patient?
  end

  def show?
    user.doctor? ||
    user.nurse? ||
    user.lab_technician? ||
    (user.patient? && record.lab_order.patient_id == user.id)
  end

  def create?
    user.lab_technician?
  end

  def update?
    user.lab_technician? && record.lab_technician_id == user.id
  end

  def destroy?
    false
  end

  class Scope < Scope
    def resolve
      if user.doctor? || user.nurse? || user.lab_technician?
        scope.all
      elsif user.patient?
        scope.joins(:lab_order).where(lab_orders: { patient_id: user.id })
      else
        scope.none
      end
    end
  end
end
