class CategoriesController < ApplicationController
  before_action :set_category, only: %i[edit update destroy]

  def index
    @pagy, @categories = pagy(current_user.categories.order(:name), limit: 10)
    @category = current_user.categories.new
  end

  def new
    @category = current_user.categories.new
  end

  def create
    @category = current_user.categories.new(category_params)

    if @category.save
      redirect_to categories_path, notice: "Category created."
    else
      @pagy, @categories = pagy(current_user.categories.order(:name), limit: 10)
      render :index, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @category.update(category_params)
      redirect_to categories_path, notice: "Category updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @category.destroy
    redirect_to categories_path, notice: "Category deleted.", status: :see_other
  end

  private
    # Scope category management to the signed-in owner.
    def set_category
      @category = current_user.categories.find(params[:id])
    end

    def category_params
      params.require(:category).permit(:name)
    end
end
