class DashboardController < ApplicationController
  def show
    snippets = current_user.snippets.includes(:category, :tags)

    @recent_snippets = snippets.recent_first.limit(6)
    @favorite_snippets = snippets.favorites_only.recent_first.limit(4)
    @categories = current_user.categories.order(:name)
    @popular_tags = current_user.tags.left_joins(:taggings).group(:id).order(Arel.sql("COUNT(taggings.id) DESC, tags.name ASC")).limit(8)
    @snippet_count = snippets.count
    @favorite_count = snippets.favorites_only.count
  end
end
