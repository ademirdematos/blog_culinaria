# frozen_string_literal: true

class RecipeSearch
  attr_reader :params

  def initialize(recipes, params)
    @recipes = recipes
    @params = parameter_hash(params)
  end

  def results
    @recipes
      .then { |scope| filter_text(scope) }
      .then { |scope| filter_exact(scope, :category) }
      .then { |scope| filter_exact(scope, :meal_type) }
      .then { |scope| filter_exact(scope, :difficulty) }
      .then { |scope| filter_ingredient(scope) }
      .then { |scope| filter_tag(scope) }
      .then { |scope| filter_time(scope) }
      .sort_by(&:published_on)
      .reverse
  end

  private

  def parameter_hash(params)
    if params.respond_to?(:to_unsafe_h)
      params.to_unsafe_h.with_indifferent_access
    else
      params.to_h.with_indifferent_access
    end
  end

  def filter_text(scope)
    query = params[:q].to_s.strip.downcase
    return scope if query.blank?

    terms = query.split(/\s+/)
    scope.select { |recipe| terms.all? { |term| recipe.searchable_text.include?(term) } }
  end

  def filter_exact(scope, key)
    value = params[key].to_s.strip
    return scope if value.blank?

    scope.select { |recipe| recipe.public_send(key).casecmp?(value) }
  end

  def filter_ingredient(scope)
    ingredient = params[:ingredient].to_s.strip
    return scope if ingredient.blank?

    scope.select do |recipe|
      recipe.ingredients.any? { |item| item.downcase.include?(ingredient.downcase) }
    end
  end

  def filter_tag(scope)
    tag = params[:tag].to_s.strip
    return scope if tag.blank?

    scope.select { |recipe| recipe.tags.any? { |recipe_tag| recipe_tag.casecmp?(tag) } }
  end

  def filter_time(scope)
    max_time = params[:max_time].to_i
    return scope if max_time.zero?

    scope.select { |recipe| recipe.total_time_minutes <= max_time }
  end
end
