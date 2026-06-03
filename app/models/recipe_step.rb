# frozen_string_literal: true

class RecipeStep < ApplicationRecord
  belongs_to :recipe

  validates :body, presence: true
  validates :position, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
end
