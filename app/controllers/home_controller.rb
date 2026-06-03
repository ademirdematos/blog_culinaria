# frozen_string_literal: true

class HomeController < ApplicationController
  def index
    @featured_recipe = Recipe.featured
    @recent_recipes = Recipe.recent(4)
    @categories = CulinaryCatalog.categories
    @tips = GastronomicTip.recent(3)
    @upcoming_live = LiveBroadcast.publicly_relevant.first
  end
end
