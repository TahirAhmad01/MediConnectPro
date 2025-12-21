class BloodGroupsController < ApplicationController
  before_action :set_blood_group, only: %i[show update destroy]

  def index
    render json: BloodGroup.all
  end

  def show
    render json: @blood_group
  end

  def create
    blood_group = BloodGroup.new(blood_group_params)
    if blood_group.save
      render json: blood_group, status: :created
    else
      render json: { errors: blood_group.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @blood_group.update(blood_group_params)
      render json: @blood_group
    else
      render json: { errors: @blood_group.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @blood_group.destroy
    head :no_content
  end

  private

  def set_blood_group
    @blood_group = BloodGroup.find(params[:id])
  end

  def blood_group_params
    params.require(:blood_group).permit(:name)
  end
end
