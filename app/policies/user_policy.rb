class UserPolicy < ApplicationPolicy
  def index?
    user.admin?
  end

  def show?
    user.admin? || user == record
  end

  def create?
    user.admin?
  end

  def update?
    user.admin? || user == record
  end

  def destroy?
    user.admin? && user != record
  end

  def assign_roles?
    user.admin?
  end

  class Scope < Scope
    def resolve
      if user.admin?
        scope.active
      else
        scope.where(id: user.id)
      end
    end
  end
end
