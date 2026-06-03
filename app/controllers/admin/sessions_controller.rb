# frozen_string_literal: true

module Admin
  class SessionsController < ApplicationController
    def new
    end

    def create
      admin_user = AdminUser.find_by(email: params[:email].to_s.strip.downcase)

      if admin_user&.authenticate(params[:password])
        session[:admin_user_id] = admin_user.id
        redirect_to admin_root_path, notice: "Bem-vindo a administracao."
      else
        flash.now[:alert] = "E-mail ou senha invalidos."
        render :new, status: :unprocessable_entity
      end
    end

    def destroy
      reset_session
      redirect_to root_path, notice: "Sessao administrativa encerrada."
    end
  end
end
