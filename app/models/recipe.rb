# frozen_string_literal: true

class Recipe < ApplicationRecord
  enum :status, { draft: 0, published: 1, archived: 2 }

  has_many :recipe_ingredients, -> { order(:position, :id) }, dependent: :destroy, inverse_of: :recipe
  has_many :recipe_steps, -> { order(:position, :id) }, dependent: :destroy, inverse_of: :recipe
  has_many :recipe_taggings, dependent: :destroy
  has_many :recipe_tags, through: :recipe_taggings
  has_many :recipe_tips, -> { order(:position, :id) }, dependent: :destroy, inverse_of: :recipe
  has_many :customer_feedbacks, dependent: :destroy
  has_many :live_broadcasts, dependent: :nullify

  validates :title, :description, :category, :meal_type, :servings, :difficulty, presence: true
  validates :slug, presence: true, uniqueness: true
  validates :prep_time_minutes, :cook_time_minutes, numericality: { greater_than_or_equal_to: 0 }
  validate :featured_recipe_must_be_published

  before_validation :set_slug, if: -> { slug.blank? && title.present? }
  after_save :clear_other_featured_recipes, if: -> { featured? && published? }

  scope :published_catalog, -> { published.includes(:recipe_ingredients, :recipe_steps, :recipe_tags, :recipe_tips) }
  scope :recent_first, -> { order(published_on: :desc, created_at: :desc) }

  def self.find(*ids)
    return super unless ids.one?

    id = ids.first
    return super unless id.is_a?(String) && id.match?(/\D/)

    find_by(slug: id)
  end

  def self.recent(limit = 3)
    published_catalog.recent_first.limit(limit).to_a
  end

  def self.featured
    published_catalog.find_by(featured: true) || published_catalog.recent_first.first
  end

  def self.search(params)
    RecipeSearch.new(published_catalog.to_a, params).results
  end

  def self.seed_defaults!
    CulinaryCatalog::RECIPES.each do |attributes|
      recipe = find_or_initialize_by(slug: attributes.fetch(:slug))
      recipe.assign_attributes(attributes.except(:ingredients, :steps, :tags, :tips).merge(status: :published))
      recipe.featured = true if recipe.slug == "risoto-limao-siciliano"
      recipe.save!

      recipe.replace_ordered_children(:recipe_ingredients, attributes.fetch(:ingredients), :name)
      recipe.replace_ordered_children(:recipe_steps, attributes.fetch(:steps), :body)
      recipe.replace_ordered_children(:recipe_tips, attributes.fetch(:tips, []), :body)
      recipe.replace_tags(attributes.fetch(:tags, []))
    end
  end

  def ingredients
    recipe_ingredients.map(&:name)
  end

  def steps
    recipe_steps.map(&:body)
  end

  def tags
    recipe_tags.map(&:name)
  end

  def tips
    recipe_tips.map(&:body)
  end

  def approved_feedbacks
    customer_feedbacks.approved.order(created_at: :desc)
  end

  def total_time_minutes
    prep_time_minutes + cook_time_minutes
  end

  def time_label
    return "#{prep_time_minutes} min" if cook_time_minutes.zero?

    "#{total_time_minutes} min"
  end

  def to_param
    slug
  end

  def searchable_text
    [
      title,
      description,
      category,
      meal_type,
      difficulty,
      ingredients,
      tags
    ].flatten.join(" ").downcase
  end

  def ingredients_text
    ingredients.join("\n")
  end

  def ingredients_text=(value)
    @ingredients_text = value
  end

  def steps_text
    steps.join("\n")
  end

  def steps_text=(value)
    @steps_text = value
  end

  def tags_text
    tags.join(", ")
  end

  def tags_text=(value)
    @tags_text = value
  end

  def tips_text
    tips.join("\n")
  end

  def tips_text=(value)
    @tips_text = value
  end

  def sync_editable_lists!
    replace_ordered_children(:recipe_ingredients, split_lines(@ingredients_text), :name) if defined?(@ingredients_text)
    replace_ordered_children(:recipe_steps, split_lines(@steps_text), :body) if defined?(@steps_text)
    replace_ordered_children(:recipe_tips, split_lines(@tips_text), :body) if defined?(@tips_text)
    replace_tags(split_tags(@tags_text)) if defined?(@tags_text)
  end

  def replace_ordered_children(association_name, values, attribute)
    public_send(association_name).destroy_all
    values.reject(&:blank?).each.with_index(1) do |value, position|
      public_send(association_name).create!(attribute => value.strip, position: position)
    end
  end

  def replace_tags(names)
    self.recipe_tags = names.reject(&:blank?).map do |name|
      RecipeTag.find_or_create_by!(name: name.strip.downcase)
    end
  end

  private

  def set_slug
    self.slug = title.parameterize
  end

  def featured_recipe_must_be_published
    errors.add(:featured, "deve estar publicada") if featured? && !published?
  end

  def clear_other_featured_recipes
    Recipe.where(featured: true).where.not(id: id).update_all(featured: false, updated_at: Time.current)
  end

  def split_lines(value)
    value.to_s.lines.map(&:strip)
  end

  def split_tags(value)
    value.to_s.split(",").map(&:strip)
  end
end
