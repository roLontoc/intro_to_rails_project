class VinylsController < ApplicationController
  def index
    @vinyls = Vinyl.all
  end

  def show
    @vinyl = Vinyl.find(params[:id])
    @genres = @vinyl.genres
    @songs = @vinyl.songs
  end
end
