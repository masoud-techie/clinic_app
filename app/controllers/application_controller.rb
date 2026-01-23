class ApplicationController < ActionController::Base
  include Pundit::Authorization

  before_action :configure_permitted_parameters, if: :devise_controller?

  # Pundit: rescue authorization errors
  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  # Ensure user is authenticated for most actions
  before_action :authenticate_user!, unless: :devise_controller?

  # def dashboard
  #   case
  #   when current_user.admin?
  #     redirect_to users_path
  #   when current_user.provider?
  #     redirect_to provider_dashboard_path
  #   when current_user.patient?
  #     redirect_to patient_dashboard_path
  #   else
  #     redirect_to root_path, alert: "Role not recognized."
  #   end
  # end

  # def pages_home
  #   render "pages/home"
  # end

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :email ])
    devise_parameter_sanitizer.permit(:account_update, keys: [ :email ])
  end

  private

  def user_not_authorized
    flash[:alert] = "You are not authorized to perform this action."
    redirect_to(request.referrer || root_path)
  end

  # Helper to check if user has required role
  def require_role(*roles)
    unless roles.any? { |role| current_user.has_role?(role) }
      flash[:alert] = "You don't have permission to access this page."
      redirect_to root_path
    end
  end
end
