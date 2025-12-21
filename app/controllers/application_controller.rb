class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
    protect_from_forgery with: :null_session

    rescue_from ActiveRecord::RecordNotFound do
      render json: { error: "Not found" }, status: :not_found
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