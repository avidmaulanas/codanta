class ApplicationController < ActionController::Base
  include Authentication
  include Pagy::Method
  include PublicFormProtection

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  helper_method :current_user

  private
    # Read the authenticated user from the session-backed Current object.
    def current_user
      Current.user
    end
end
