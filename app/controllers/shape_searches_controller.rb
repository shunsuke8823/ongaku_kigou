class ShapeSearchesController < ApplicationController
  def index
    @features = Feature.order(:position)

    @selected_feature_ids = (params[:feature_ids] || []).map(&:to_i)
    @selected_feature_ids = @selected_feature_ids & @features.map(&:id)
    @selected_features = Feature.where(id: @selected_feature_ids).order(:position)

    if @selected_feature_ids.any?
      @found_symbols = MusicalSymbol.with_all_features(@selected_feature_ids)
      @last_feature = @selected_features.find { |feature| feature.id == @selected_feature_ids.last }
    end
  end
end
