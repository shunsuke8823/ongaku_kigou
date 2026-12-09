class ShapeSearchesController < ApplicationController
  def index
    @features = Feature.order(:position)

    @selected_feature_ids = (params[:feature_ids] || []).map(&:to_i)
    @selected_features = Feature.where(id: @selected_feature_ids).order(:position)
  end
end
