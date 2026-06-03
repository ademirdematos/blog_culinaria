# frozen_string_literal: true

class GastronomicTip
  include ActiveModel::Model
  include ActiveModel::Attributes

  attribute :slug, :string
  attribute :title, :string
  attribute :summary, :string
  attribute :body, :string
  attribute :category, :string
  attribute :published_on, :date

  def self.all
    CulinaryCatalog.tips
  end

  def self.recent(limit = 3)
    all.sort_by(&:published_on).reverse.take(limit)
  end
end
