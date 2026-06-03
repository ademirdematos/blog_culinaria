# frozen_string_literal: true

module Admin
  class DashboardController < BaseController
    def index
      @recipes_count = Recipe.count
      @pending_feedbacks_count = CustomerFeedback.pending.count
      @scheduled_lives_count = LiveBroadcast.scheduled.count
    end
  end
end
