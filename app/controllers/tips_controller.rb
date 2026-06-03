# frozen_string_literal: true

class TipsController < ApplicationController
  def index
    @tips = GastronomicTip.recent(12)
  end
end
