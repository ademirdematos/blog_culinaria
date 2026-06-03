# frozen_string_literal: true

require "test_helper"

class CustomerFeedbackFlowTest < ActionDispatch::IntegrationTest
  test "customer feedback is pending until admin approval" do
    recipe = Recipe.find("risoto-limao-siciliano")

    post recipe_customer_feedbacks_path(recipe), params: {
      customer_feedback: {
        customer_name: "Clara",
        body: "Ficou perfeito."
      }
    }

    feedback = recipe.customer_feedbacks.last
    assert_redirected_to recipe_path(recipe)
    assert feedback.pending?

    get recipe_path(recipe)
    assert_no_match "Ficou perfeito.", response.body

    feedback.approved!

    get recipe_path(recipe)
    assert_match "Ficou perfeito.", response.body
  end

  test "invalid feedback re-renders recipe page" do
    recipe = Recipe.find("risoto-limao-siciliano")

    post recipe_customer_feedbacks_path(recipe), params: {
      customer_feedback: {
        customer_name: "",
        body: ""
      }
    }

    assert_response :unprocessable_entity
    assert_select ".form-errors"
  end
end
