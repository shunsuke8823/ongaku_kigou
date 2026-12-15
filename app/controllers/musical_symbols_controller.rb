class MusicalSymbolsController < ApplicationController
  def show
    @musical_symbol = MusicalSymbol.find(params[:id])
  end
end
