class Users::RegistrationsController < Devise::RegistrationsController
  # Always create patient role and associated patient record
  def new
    super
  end

  def create
    build_resource(sign_up_params)
    resource.role = "patient"

    if resource.save
      create_patient_for(resource)
      sign_up(resource_name, resource)
      respond_with resource, location: after_sign_up_path_for(resource)
    else
      clean_up_passwords resource
      set_minimum_password_length
      respond_with resource
    end
  end

  private

  def sign_up_params
    params.require(:user).permit(:email, :password, :password_confirmation, :full_name, :blood_group_id)
  end

  def create_patient_for(user)
    full_name = params[:user][:full_name].presence || user.email
    blood_group_id = params[:user][:blood_group_id]

    Patient.find_or_create_by!(user: user) do |p|
      p.full_name = full_name
      p.blood_group_id = blood_group_id
    end
  end
end
