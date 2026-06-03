# frozen_string_literal: true

require "test_helper"

class AdminRecipeManagementTest < ActionDispatch::IntegrationTest
  setup do
    @admin = AdminUser.create!(
      name: "Admin",
      email: "recipes-admin@example.com",
      password: "secret123",
      password_confirmation: "secret123"
    )

    post admin_session_path, params: { email: @admin.email, password: "secret123" }
  end

  test "admin creates edits features and deletes recipe" do
    post admin_recipes_path, params: {
      recipe: {
        title: "Bolo simples",
        description: "Macio para o cafe.",
        cover_image_url: "https://example.com/bolo.jpg",
        category: "Sobremesas",
        meal_type: "Cafe da tarde",
        prep_time_minutes: 15,
        cook_time_minutes: 35,
        servings: "8 fatias",
        difficulty: "Facil",
        published_on: Date.current,
        status: "published",
        featured: "1",
        ingredients_text: "2 ovos\n1 xicara de farinha",
        steps_text: "Misture tudo\nAsse ate dourar",
        tags_text: "bolo, simples",
        tips_text: "Use forma untada"
      }
    }

    recipe = Recipe.find_by!(slug: "bolo-simples")
    assert_redirected_to admin_recipe_path(recipe)
    assert recipe.published?
    assert recipe.featured?
    assert_equal [ "2 ovos", "1 xicara de farinha" ], recipe.ingredients

    get recipe_path(recipe)

    assert_response :success
    assert_select "h1", "Bolo simples"

    patch admin_recipe_path(recipe), params: {
      recipe: {
        title: "Bolo simples de baunilha",
        description: recipe.description,
        cover_image_url: recipe.cover_image_url,
        category: recipe.category,
        meal_type: recipe.meal_type,
        prep_time_minutes: recipe.prep_time_minutes,
        cook_time_minutes: recipe.cook_time_minutes,
        servings: recipe.servings,
        difficulty: recipe.difficulty,
        published_on: recipe.published_on,
        status: "archived",
        featured: "0",
        ingredients_text: recipe.ingredients_text,
        steps_text: recipe.steps_text,
        tags_text: recipe.tags_text,
        tips_text: recipe.tips_text
      }
    }

    assert_redirected_to admin_recipe_path(recipe.reload)
    assert recipe.reload.archived?

    get recipe_path(recipe)

    assert_response :not_found

    delete admin_recipe_path(recipe)

    assert_redirected_to admin_recipes_path
    assert_nil Recipe.find_by(slug: "bolo-simples")
  end
end
