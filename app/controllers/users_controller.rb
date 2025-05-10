class UsersController < ApplicationController
  skip_before_action :authenticate_request, only: [ :create ]

  before_action :set_user, only: [ :show, :destroy ]

  def index
    @users = User.all
    render json: @users, status: :ok
  end

  def show
    render @user, status: :ok
  end

  def create
    @user = User.new(user_params)
    if @user.save
      render json: @user, status: :created
    else
      render json: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @user.destroy
    render json: { "msg": "User deleted" }, status: :ok
  end

  private

  def user_params
    params.require(:user).permit(:email, :password)
  end

  def set_user
    @user = User.find_by(email: params[:email])
  end
end
