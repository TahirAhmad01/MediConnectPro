class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
    protect_from_forgery with: :null_session

    before_action :authenticate_user!, unless: :devise_controller?

    rescue_from ActiveRecord::RecordNotFound do
      respond_to do |format|
        format.html { redirect_to root_path, alert: "Not found" }
        format.json { render json: { error: "Not found" }, status: :not_found }
      end
    end

    rescue_from CanCan::AccessDenied do |_exception|
      redirect_to root_path, alert: "You can't access this page"
    end

  helper_method :current_user_role, :patient?, :doctor?, :admin?

  def current_user_role
    current_user&.role
  end

  def patient?
    current_user_role == "patient"
  end

  def doctor?
    current_user_role == "doctor"
  end

  def admin?
    current_user_role == "admin"
  end
end
