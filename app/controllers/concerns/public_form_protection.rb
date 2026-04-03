module PublicFormProtection
  extend ActiveSupport::Concern

  MINIMUM_SUBMIT_DELAY = 2.seconds
  TOKEN_MAX_AGE = 2.hours
  HONEYPOT_PARAM = :middle_name
  TOKEN_PARAM = :public_form_token

  included do
    helper_method :public_form_token
  end

  private
    # Generate a signed token so public forms can be verified without storing
    # per-request state on the server.
    def public_form_token(purpose)
      public_form_verifier.generate({ purpose: purpose.to_s, issued_at: Time.current.to_i }, purpose: "public_form", expires_in: TOKEN_MAX_AGE)
    end

    # Reject bot-like submissions that fill the honeypot or submit too quickly.
    def valid_public_form_submission?(purpose)
      return false if params[HONEYPOT_PARAM].present?

      payload = public_form_verifier.verified(params[TOKEN_PARAM], purpose: "public_form")
      return false if payload.blank?
      return false unless payload["purpose"] == purpose.to_s

      issued_at = Time.zone.at(payload["issued_at"].to_i)
      Time.current - issued_at >= MINIMUM_SUBMIT_DELAY
    end

    # Use a generic response so the protection details are not exposed to bots.
    def reject_public_form_submission(fallback_location)
      redirect_to fallback_location, alert: "We couldn't verify your request. Please try again."
    end

    def public_form_verifier
      @public_form_verifier ||= Rails.application.message_verifier(:public_form)
    end
end
