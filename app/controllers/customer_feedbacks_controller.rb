# frozen_string_literal: true

class CustomerFeedbacksController < ApplicationController
  def create
    @recipe = Recipe.published.find_by!(slug: params[:recipe_id])
    @customer_feedback = @recipe.customer_feedbacks.new(feedback_params.merge(status: :pending))

    if @customer_feedback.save
      redirect_to recipe_path(@recipe), notice: "Comentario enviado para moderacao."
    else
      @approved_feedbacks = @recipe.approved_feedbacks
      @related_recipes = related_recipes
      render "recipes/show", status: :unprocessable_entity
    end
  end

  private

  def feedback_params
    params.require(:customer_feedback).permit(:customer_name, :body)
  end

  def related_recipes
    Recipe.published_catalog
      .reject { |recipe| recipe.slug == @recipe.slug }
      .select { |recipe| recipe.category == @recipe.category || (recipe.tags & @recipe.tags).any? }
      .take(3)
  end
end
