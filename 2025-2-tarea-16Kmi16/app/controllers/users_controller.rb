class UsersController < ApplicationController
  def all
    @users = User.all
    render json: @users
  end

  def create
    @user = User.new(user_params)
    if @user.save
      render json: @user, status: :created
    else
      render json: @user.errors, status: :unprocessable_entity
    end
  end

  def user_params
    params.require(:user).permit(:name, :email)
  end

  def destroy
    @user = User.find(params[:id_user])
    @user.destroy
    head :no_content
  end

  def destroy_all
    @users = User.all
    @users.destroy_all
    head :no_content
  end

  def subscribe
    @user = User.find(params[:id_user])
    @calendar = Calendar.find(params[:id_calendar])
    @user.calendars << @calendar
    render json: { msg: "Se suscribio #{@user.name} a #{@calendar.name}" }
  end
end