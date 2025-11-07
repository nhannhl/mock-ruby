class TeamsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_team, only: [:edit, :update, :destroy]

  def index
    if params[:q].present?
      @teams = Team.where("name LIKE ?", "%#{params[:q]}%").order(:id)
    else
      @teams = Team.order(:id)
    end
  end

  def new
    @team = Team.new
  end

  def create
    @team = Team.new(team_params)
    if @team.save
      redirect_to teams_path, notice: "Team đã được tạo thành công."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @team.update(team_params)
      redirect_to teams_path, notice: "Cập nhật thành công."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @team.destroy
    redirect_to teams_path, notice: "Đã xóa team."
  end

  private

  def set_team
    @team = Team.find(params[:id])
  end

  def team_params
    params.require(:team).permit(:name)
  end
end
