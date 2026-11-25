class Api::V1::WelcomeController < ApplicationController

  def index
    @colors = Color.limit(16)
  end

  def colors
    @colors = Color.all
    # render json: { color: @color.as_json(only: [:rgb_hash]) }
    # render json: { color: @color.as_json }
    render :index
  end

  def about
  end
end
