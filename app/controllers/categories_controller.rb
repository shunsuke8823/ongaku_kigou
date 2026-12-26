class CategoriesController < ApplicationController
  def index
    @categories = Category.order(:position)
    @symbol_counts = SymbolCategory.group(:category_id).count
  end

  def show
    @category = Category.find(params[:id])
    @musical_symbols = @category.musical_symbols.order(:id)
  end
end
