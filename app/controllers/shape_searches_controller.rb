class ShapeSearchesController < ApplicationController
  def index
    @features = Feature.order(:position)

    @selected_feature_ids = (params[:feature_ids] || []).map(&:to_i)
  end
end
