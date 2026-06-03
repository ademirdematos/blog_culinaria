# frozen_string_literal: true

module Admin
  class CustomerFeedbacksController < BaseController
    before_action :set_feedback, only: %i[approve reject destroy]

    def index
      @feedbacks = CustomerFeedback.includes(:recipe).order(created_at: :desc)
    end

    def approve
      @feedback.approved!
      redirect_to admin_customer_feedbacks_path, notice: "Comentario aprovado."
    end

    def reject
      @feedback.rejected!
      redirect_to admin_customer_feedbacks_path, notice: "Comentario rejeitado."
    end

    def destroy
      @feedback.destroy
      redirect_to admin_customer_feedbacks_path, notice: "Comentario removido."
    end

    private

    def set_feedback
      @feedback = CustomerFeedback.find(params[:id])
    end
  end
end
