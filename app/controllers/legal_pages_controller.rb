class LegalPagesController < ApplicationController
  allow_unauthenticated_access only: %i[terms privacy]

  def terms
    @document = LegalDocument.terms_of_service
    render :show
  end

  def privacy
    @document = LegalDocument.privacy_policy
    render :show
  end
end
