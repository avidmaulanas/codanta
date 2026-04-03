class SnippetsController < ApplicationController
  before_action :set_collections, only: %i[index favorites new create edit update]
  before_action :set_snippet, only: %i[show edit update destroy toggle_favorite]

  def index
    @selected_category = current_user.categories.find_by(id: params[:category_id])
    @selected_tag = current_user.tags.find_by(id: params[:tag_id])
    @snippets = filtered_snippets.includes(:category, :tags).recent_first
  end

  def show
    @view_mode = params[:view].presence_in(%w[source preview split]) || default_view_mode(@snippet)
  end

  def new
    @snippet = current_user.snippets.new(language: "ruby")
  end

  def create
    @snippet = current_user.snippets.new(snippet_params)

    if @snippet.save
      redirect_to @snippet, notice: "Snippet created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @snippet.update(snippet_params)
      redirect_to @snippet, notice: "Snippet updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @snippet.destroy
    redirect_to snippets_path, notice: "Snippet deleted.", status: :see_other
  end

  def favorites
    # Reuse the same filter UI data as the snippets index.
    @selected_category = nil
    @selected_tag = nil
    @snippets = current_user.snippets.favorites_only.includes(:category, :tags).recent_first
    render :index
  end

  def toggle_favorite
    @snippet.update!(favorite: !@snippet.favorite)
    redirect_back fallback_location: @snippet, notice: "Favorite updated."
  end

  private
    # Scope every lookup to the current user to prevent data leaks.
    def set_snippet
      @snippet = current_user.snippets.includes(:category, :tags).find(params[:id])
    end

    # Load sidebar and form options once per request branch.
    def set_collections
      @categories = current_user.categories.order(:name)
      @languages = Snippet::LANGUAGES
      @tags = current_user.tags.alphabetical.limit(20)
    end

    # Build a composable query for search and filter controls.
    def filtered_snippets
      scope = current_user.snippets
      scope = scope.search_query(params[:q])
      scope = scope.for_category(params[:category_id])
      scope = scope.for_language(params[:language])
      scope = scope.favorites_only if params[:favorite] == "1"
      scope = scope.joins(:taggings).where(taggings: { tag_id: params[:tag_id] }) if params[:tag_id].present?
      scope.distinct
    end

    # Prefer preview by default for content types that benefit from rendering.
    def default_view_mode(snippet)
      snippet.markdown? || snippet.html? ? "split" : "source"
    end

    # Keep tag editing as a single text input for fast snippet entry.
    def snippet_params
      params.require(:snippet).permit(:title, :description, :content, :language, :filename, :favorite, :category_id, :tag_names)
    end
end
