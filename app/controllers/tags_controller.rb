class TagsController < ApplicationController
  def show
    @tag = current_user.tags.find(params[:id])
    @snippets = current_user.snippets.joins(:taggings).where(taggings: { tag_id: @tag.id }).includes(:category, :tags).recent_first.distinct
  end
end
