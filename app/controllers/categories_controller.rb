class CategoriesController < ApplicationController
  def index
    @categories = Category.order(:position).includes(:musical_symbols)
  end

  def show
  end
end
