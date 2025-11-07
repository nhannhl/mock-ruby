class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin!
  before_action :set_user, only: [:edit, :update, :destroy]

  def index
    @q = params[:q]

    @users = case current_user.role
            when "super_admin"
              User.includes(:team).all
            when "admin"
              User.includes(:team).where(role: ["user", "admin"])
            else # user thường
              User.includes(:team).where(id: current_user.id)
            end

    if @q.present?
      @users = @users.where("users.email LIKE ?", "%#{@q}%")
    end
  end

  def new
    @user = User.new
    @teams = Team.all
  end

  def create
    @user = User.new(user_params)
    @teams = Team.all
    if @user.save
      redirect_to users_path, notice: "User đã được tạo thành công."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @teams = Team.all
  end

  def update
    @teams = Team.all
    if cannot_edit_user?(@user)
      redirect_to users_path, alert: "Bạn không có quyền chỉnh sửa admin khác."
      return
    end

    if @user.update(user_params)
      redirect_to users_path, notice: "Cập nhật user thành công."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if cannot_edit_user?(@user)
      redirect_to users_path, alert: "Bạn không có quyền xóa admin khác."
      return
    end

    @user.destroy
    redirect_to users_path, notice: "Đã xóa user."
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    allowed = [:email, :password, :password_confirmation, :team_id, :avatar]
    allowed << :role if current_user.super_admin?
    params.require(:user).permit(*allowed)
  end

  def authorize_admin!
    unless current_user.admin_or_super?
      redirect_to root_path, alert: "Bạn không có quyền truy cập trang này."
    end
  end

  def cannot_edit_user?(target_user)
    current_user.admin? && target_user.admin_or_super?
  end
end
