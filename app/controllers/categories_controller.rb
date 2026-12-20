class CategoriesController < ApplicationController
  def index
    @categories = Category.order(:position).includes(:musical_symbols)
  end

  def show
    @category = Category.find(params[:id])
    @musical_symbols = @category.musical_symbols.order(:id)
  end
end
