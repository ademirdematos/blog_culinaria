# frozen_string_literal: true

require "test_helper"

class AdminAccessTest < ActionDispatch::IntegrationTest
  setup do
    @admin = AdminUser.create!(
      name: "Admin",
      email: "admin@example.com",
      password: "secret123",
      password_confirmation: "secret123"
    )
  end

  test "unauthenticated users are redirected away from admin" do
    get admin_root_path

    assert_redirected_to new_admin_session_path
  end

  test "admin can sign in and sign out" do
    post admin_session_path, params: { email: @admin.email, password: "secret123" }

    assert_redirected_to admin_root_path
    follow_redirect!
    assert_response :success
    assert_select "h1", "Painel"

    delete admin_session_path

    assert_redirected_to root_path
  end
end
