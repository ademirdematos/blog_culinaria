# frozen_string_literal: true

module Admin
  class BaseController < ApplicationController
    layout "application"
    before_action :require_admin_user
    helper_method :current_admin_user

    private

    def current_admin_user
      @current_admin_user ||= AdminUser.find_by(id: session[:admin_user_id])
    end

    def require_admin_user
      return if current_admin_user

      redirect_to new_admin_session_path, alert: "Entre para acessar a administracao."
    end
  end
end
