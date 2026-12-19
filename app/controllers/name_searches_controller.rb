class NameSearchesController < ApplicationController
  def index
    @query = params[:q].to_s
    @found_symbols = MusicalSymbol.search_by_name(@query)
  end
end
