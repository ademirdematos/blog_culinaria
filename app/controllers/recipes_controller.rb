# frozen_string_literal: true

class RecipesController < ApplicationController
  before_action :set_filter_options, only: :index

  def index
    @recipes = Recipe.search(params)
  end

  def show
    @recipe = Recipe.published.find_by(slug: params[:id])
    raise ActiveRecord::RecordNotFound, "Recipe not found" unless @recipe

    @customer_feedback = CustomerFeedback.new
    @approved_feedbacks = @recipe.approved_feedbacks
    @related_recipes = Recipe.published_catalog
      .reject { |recipe| recipe.slug == @recipe.slug }
      .select { |recipe| recipe.category == @recipe.category || (recipe.tags & @recipe.tags).any? }
      .take(3)
  end

  private

  def set_filter_options
    @categories = CulinaryCatalog.categories
    @meal_types = CulinaryCatalog.meal_types
    @difficulties = CulinaryCatalog.difficulties
    @ingredients = CulinaryCatalog.ingredients
    @tags = CulinaryCatalog.tags
  end
end
