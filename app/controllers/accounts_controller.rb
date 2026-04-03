class AccountsController < ApplicationController
  def show
  end

  def update
    unless current_user.authenticate(account_password_params[:current_password])
      flash.now[:alert] = "Current password is incorrect."
      render :show, status: :unprocessable_entity
      return
    end

    if current_user.update(password_update_attributes)
      redirect_to account_path, notice: "Password updated."
    else
      flash.now[:alert] = "Please review the password form."
      render :show, status: :unprocessable_entity
    end
  end

  def destroy
    # Remove the session cookie after deleting the user so the browser cannot resume access.
    current_user.destroy!
    Current.session = nil
    cookies.delete(:session_id)
    redirect_to new_session_path, notice: "Account deleted.", status: :see_other
  end

  private
    # Keep account form params explicit so password updates stay easy to audit.
    def account_password_params
      params.require(:account).permit(:current_password, :password, :password_confirmation)
    end

    def password_update_attributes
      account_password_params.except(:current_password)
    end
end
