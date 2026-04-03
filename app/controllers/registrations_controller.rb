class RegistrationsController < ApplicationController
  allow_unauthenticated_access only: %i[new create]
  rate_limit to: 5, within: 10.minutes, only: :create, with: -> { redirect_to register_path, alert: "Try again later." }

  def new
    @user = User.new
  end

  def create
    return reject_public_form_submission(register_path) unless valid_public_form_submission?(:registration)

    @user = User.new(user_params)

    if @user.save
      start_new_session_for(@user)
      redirect_to root_path, notice: "Welcome to Codanta."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private
    # Keep registration inputs explicit and easy to audit.
    def user_params
      params.require(:user).permit(:email_address, :password, :password_confirmation)
    end
end
