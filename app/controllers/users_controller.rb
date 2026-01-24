class UsersController < ApplicationController
    skip_before_action :verify_authenticity_token
    before_action :authenticate_user, only: [:show]
    def index 
      @user = User.all
      render json: @user
    end
	def create
    # byebug
		@user = User.create(user_params)
		if @user.save
      token = JsonWebToken.encode(user_id: @user.id)
			render json: {message: "User was successfully created", token: token}
    else
      render json: {message: "Issue saving user", error: @user.errors.full_messages}
    end
	end

  def show
    render json: @current_user
  end
  private 
    def authenticate_user
    byebug
    header = request.headers['Authorization']
    if header.present?
      token = header.split("").last
      decoded = JsonWebToken.decode(token)
      user_id = decode[:user_id]
      # if decode
        @current_user = User.find_by(id: user_id)
        byebug
      # end
    end
  end
  # def find_by_token
  #   byebug
  #   @user = JsonWebToken.encode(user_id: @user.id)
  # end
  def user_params
    params.require(:user).permit(:email, :password, :name)
  end
end
