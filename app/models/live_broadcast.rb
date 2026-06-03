# frozen_string_literal: true

class LiveBroadcast < ApplicationRecord
  YOUTUBE_HOST_PATTERN = /\A(?:www\.)?(?:youtube\.com|youtu\.be)\z/

  enum :status, { draft: 0, scheduled: 1, live: 2, finished: 3, canceled: 4 }
  enum :facebook_distribution_status,
    { pending: 0, queued: 1, posted: 2, failed: 3, not_configured: 4 },
    prefix: :facebook
  enum :instagram_distribution_status,
    { pending: 0, queued: 1, posted: 2, failed: 3, not_configured: 4 },
    prefix: :instagram

  belongs_to :recipe, optional: true

  validates :title, :youtube_url, presence: true
  validate :youtube_url_must_be_valid

  before_validation :extract_youtube_video_id

  scope :publicly_relevant, -> { where(status: %i[scheduled live]).order(:scheduled_at, :created_at) }

  def distribute_to_social!
    MetaSocialDistributor.new(self).call
  end

  private

  def youtube_url_must_be_valid
    uri = URI.parse(youtube_url.to_s)
    errors.add(:youtube_url, "deve ser uma URL do YouTube") unless uri.host&.match?(YOUTUBE_HOST_PATTERN)
  rescue URI::InvalidURIError
    errors.add(:youtube_url, "deve ser uma URL valida")
  end

  def extract_youtube_video_id
    uri = URI.parse(youtube_url.to_s)
    self.youtube_video_id =
      if uri.host&.include?("youtu.be")
        uri.path.delete_prefix("/")
      else
        Rack::Utils.parse_nested_query(uri.query).fetch("v", nil)
      end
  rescue URI::InvalidURIError
    self.youtube_video_id = nil
  end
end
