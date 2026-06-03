# frozen_string_literal: true

module Admin
  class RecipesController < BaseController
    before_action :set_recipe, only: %i[show edit update destroy]

    def index
      @recipes = Recipe.recent_first.includes(:recipe_tags)
    end

    def show
    end

    def new
      @recipe = Recipe.new(status: :draft, published_on: Date.current)
    end

    def create
      @recipe = Recipe.new(recipe_params)

      if save_recipe
        redirect_to admin_recipe_path(@recipe), notice: "Receita criada."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      @recipe.assign_attributes(recipe_params)

      if save_recipe
        redirect_to admin_recipe_path(@recipe), notice: "Receita atualizada."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @recipe.destroy
      redirect_to admin_recipes_path, notice: "Receita removida."
    end

    private

    def set_recipe
      @recipe = Recipe.find_by!(slug: params[:id])
    end

    def save_recipe
      Recipe.transaction do
        @recipe.save!
        @recipe.sync_editable_lists!
      end
      true
    rescue ActiveRecord::RecordInvalid
      false
    end

    def recipe_params
      params.require(:recipe).permit(
        :slug,
        :title,
        :description,
        :cover_image_url,
        :category,
        :meal_type,
        :prep_time_minutes,
        :cook_time_minutes,
        :servings,
        :difficulty,
        :published_on,
        :status,
        :featured,
        :ingredients_text,
        :steps_text,
        :tags_text,
        :tips_text
      )
    end
  end
end
