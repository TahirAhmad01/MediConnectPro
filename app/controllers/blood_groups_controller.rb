class BloodGroupsController < ApplicationController
  before_action :set_blood_group, only: %i[show edit update destroy]

  def index
    @blood_groups = BloodGroup.order(:name)
  end

  def show; end

  def new
    @blood_group = BloodGroup.new
  end

  def edit; end

  def create
    @blood_group = BloodGroup.new(blood_group_params)
    if @blood_group.save
      redirect_to @blood_group, notice: "Blood group created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @blood_group.update(blood_group_params)
      redirect_to @blood_group, notice: "Blood group updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @blood_group.destroy
    redirect_to blood_groups_path, notice: "Blood group deleted"
  end

  private

  def set_blood_group
    @blood_group = BloodGroup.find(params[:id])
  end

  def blood_group_params
    params.require(:blood_group).permit(:name)
  end
end
