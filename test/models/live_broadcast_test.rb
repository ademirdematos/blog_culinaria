# frozen_string_literal: true

require "test_helper"

class LiveBroadcastTest < ActiveSupport::TestCase
  test "extracts youtube video id from valid youtube url" do
    live = LiveBroadcast.create!(
      title: "Risoto ao vivo",
      youtube_url: "https://www.youtube.com/watch?v=abc123",
      status: :scheduled
    )

    assert_equal "abc123", live.youtube_video_id
  end

  test "rejects non youtube url" do
    live = LiveBroadcast.new(title: "Live", youtube_url: "https://example.com/watch?v=abc123")

    assert_not live.valid?
    assert_includes live.errors[:youtube_url], "deve ser uma URL do YouTube"
  end

  test "social distribution records missing meta credentials" do
    live = LiveBroadcast.create!(
      title: "Brownie ao vivo",
      youtube_url: "https://youtu.be/brownie123",
      status: :scheduled
    )

    with_env("META_ACCESS_TOKEN" => nil, "META_FACEBOOK_PAGE_ID" => nil, "META_INSTAGRAM_BUSINESS_ID" => nil) do
      assert_not live.distribute_to_social!
    end

    assert live.reload.facebook_not_configured?
    assert live.instagram_not_configured?
  end

  private

  def with_env(values)
    previous = values.transform_values { |_value| nil }
    values.each_key { |key| previous[key] = ENV[key] }
    values.each { |key, value| value.nil? ? ENV.delete(key) : ENV[key] = value }
    yield
  ensure
    previous.each { |key, value| value.nil? ? ENV.delete(key) : ENV[key] = value }
  end
end
