# frozen_string_literal: true

class AdminUser < ApplicationRecord
  has_secure_password

  normalizes :email, with: ->(email) { email.to_s.strip.downcase }

  validates :name, :email, presence: true
  validates :email, uniqueness: true
end
