# frozen_string_literal: true

require "test_helper"

class RecipeSearchTest < ActiveSupport::TestCase
  test "search matches title description ingredients category and tags" do
    results = Recipe.search(q: "pepino vegetariana")

    assert_equal [ "salada-grao-de-bico" ], results.map(&:slug)
  end

  test "time filter uses total preparation and cooking time" do
    results = Recipe.search(max_time: 30)

    assert_includes results.map(&:slug), "panqueca-banana-aveia"
    assert_includes results.map(&:slug), "salada-grao-de-bico"
    assert_not_includes results.map(&:slug), "frango-assado-ervas"
  end
end
