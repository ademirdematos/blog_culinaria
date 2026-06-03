# frozen_string_literal: true

class RecipeTag < ApplicationRecord
  has_many :recipe_taggings, dependent: :destroy
  has_many :recipes, through: :recipe_taggings

  validates :name, presence: true, uniqueness: true
end
