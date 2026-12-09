class ShapeSearchesController < ApplicationController
  def index
    @features = Feature.order(:position)
  end
end
