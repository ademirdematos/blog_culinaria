# frozen_string_literal: true

class MetaSocialDistributor
  REQUIRED_KEYS = %w[META_ACCESS_TOKEN META_FACEBOOK_PAGE_ID META_INSTAGRAM_BUSINESS_ID].freeze

  def initialize(live_broadcast)
    @live_broadcast = live_broadcast
  end

  def call
    unless configured?
      live_broadcast.update!(
        facebook_distribution_status: :not_configured,
        instagram_distribution_status: :not_configured,
        distribution_message: "Configure META_ACCESS_TOKEN, META_FACEBOOK_PAGE_ID e META_INSTAGRAM_BUSINESS_ID."
      )
      return false
    end

    live_broadcast.update!(
      facebook_distribution_status: :queued,
      instagram_distribution_status: :queued,
      distribution_message: "Divulgacao enfileirada para Facebook e Instagram."
    )
    MetaSocialDistributionJob.perform_later(live_broadcast)
    true
  end

  private

  attr_reader :live_broadcast

  def configured?
    REQUIRED_KEYS.all? { |key| ENV[key].present? }
  end
end
