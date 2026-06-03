# frozen_string_literal: true

require "test_helper"

class CulinaryBlogTest < ActionDispatch::IntegrationTest
  test "home page shows featured recipes, categories, and tips" do
    get root_path

    assert_response :success
    assert_select "h1", "Cozinha Clara"
    assert_select ".recipe-card", minimum: 3
    assert_select ".category-pill", text: "Sobremesas"
    assert_select ".tip-card", minimum: 3
  end

  test "recipes index supports text search and filters" do
    get recipes_path, params: {
      q: "banana",
      category: "Cafe da manha",
      ingredient: "banana",
      max_time: 30,
      difficulty: "Facil",
      meal_type: "Cafe da manha"
    }

    assert_response :success
    assert_select ".recipe-card", 1
    assert_select "h3", text: "Panqueca de banana e aveia"
    assert_no_match "Risoto de limao siciliano", response.body
  end

  test "recipes can be browsed by category and tag" do
    get category_path("Sobremesas")

    assert_response :success
    assert_match "Brownie de chocolate", response.body
    assert_no_match "Frango assado com ervas", response.body

    get tag_path("vegetariana")

    assert_response :success
    assert_match "Risoto de limao siciliano", response.body
    assert_match "Salada de grao-de-bico", response.body
  end

  test "recipe detail shows ingredients, ordered steps, sharing, and metadata" do
    recipe = Recipe.find("risoto-limao-siciliano")

    get recipe_path(recipe)

    assert_response :success
    assert_select "h1", "Risoto de limao siciliano"
    assert_select ".ingredients-panel li", minimum: 5
    assert_select ".step-list li", minimum: 5
    assert_select ".share-actions a", minimum: 2
    assert_select "meta[property='og:title'][content='Risoto de limao siciliano | Cozinha Clara']"
    assert_select "meta[property='og:description'][content=?]", recipe.description
    assert_select "meta[property='og:image'][content=?]", recipe.cover_image_url
  end

  test "tips page shows gastronomic tips" do
    get tips_path

    assert_response :success
    assert_select "h1", "Notas praticas para a cozinha"
    assert_select ".tip-card.wide", minimum: 4
    assert_match "Caldo caseiro muda o resultado", response.body
  end
end
