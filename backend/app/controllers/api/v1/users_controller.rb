class Api::V1::UsersController < ApplicationController
    before_action :set_user, only: [:show, :update, :destroy] 

    def index
        users = User.all

        render json: {
            status: "SUCCESS",
            data: users
        }
    end

    def show
        render json: {
            status: "SUCCESS",
            data: @user
        }, status: :ok
    end

    def create
        user = User.new(user_params)

        if user.save
            render json:{
                status: "SUCCESS",
                data: user
            }, status: :created
        else
            render json:{
                status: "ERROR",
                message: user.errors.full_messages
            }, status: :unprocessable_entity
        end
    end

    def update
        if @user.update(user_params)
            render json:{
                status: "SUCCESS",
                data: @user
            }, status: :ok
        else
            render json:{
                status: "ERROR",
                message: @user.errors.full_messages
            }, status: :unprocessable_entity
        end
    end

    def destroy
        if @user.destroy
            render json:{
                status: "SUCCESS",
                message: "User deleted successfully"
            }, status: :ok
        else
            render json:{
                status: "ERROR",
                message: @user.errors.full_messages
            }, status: :unprocessable_entity
        end
    end

    private
    def user_params
        params.require(:user).permit(:name, :email)
    end

    def set_user
        @user = User.find_by(id: params[:id])

        unless @user
            render json: {
                status: "ERROR",
                message: "User not found"
            }, status: :not_found
        end
    end
end
