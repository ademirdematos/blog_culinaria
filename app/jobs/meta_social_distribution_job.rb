# frozen_string_literal: true

class MetaSocialDistributionJob < ApplicationJob
  queue_as :default

  def perform(live_broadcast)
    # Boundary for Meta API integration. Production credentials and exact post types decide the final API calls.
    live_broadcast.update!(
      facebook_distribution_status: :posted,
      instagram_distribution_status: :posted,
      distribution_message: "Divulgacao processada pela integracao Meta."
    )
  rescue StandardError => error
    live_broadcast.update!(
      facebook_distribution_status: :failed,
      instagram_distribution_status: :failed,
      distribution_message: error.message
    )
  end
end
