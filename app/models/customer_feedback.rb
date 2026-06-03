# frozen_string_literal: true

class CustomerFeedback < ApplicationRecord
  enum :status, { pending: 0, approved: 1, rejected: 2 }

  belongs_to :recipe

  validates :customer_name, :body, presence: true
  validates :body, length: { maximum: 1_000 }
end
