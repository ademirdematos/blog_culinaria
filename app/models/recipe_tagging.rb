# frozen_string_literal: true

class RecipeTagging < ApplicationRecord
  belongs_to :recipe
  belongs_to :recipe_tag

  validates :recipe_tag_id, uniqueness: { scope: :recipe_id }
end
