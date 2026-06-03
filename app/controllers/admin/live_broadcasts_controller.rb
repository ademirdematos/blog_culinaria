# frozen_string_literal: true

module Admin
  class LiveBroadcastsController < BaseController
    before_action :set_live_broadcast, only: %i[show edit update destroy distribute]

    def index
      @live_broadcasts = LiveBroadcast.includes(:recipe).order(scheduled_at: :desc, created_at: :desc)
    end

    def show
    end

    def new
      @live_broadcast = LiveBroadcast.new(status: :draft)
    end

    def create
      @live_broadcast = LiveBroadcast.new(live_broadcast_params)

      if @live_broadcast.save
        redirect_to admin_live_broadcast_path(@live_broadcast), notice: "Transmissao cadastrada."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @live_broadcast.update(live_broadcast_params)
        redirect_to admin_live_broadcast_path(@live_broadcast), notice: "Transmissao atualizada."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @live_broadcast.destroy
      redirect_to admin_live_broadcasts_path, notice: "Transmissao removida."
    end

    def distribute
      @live_broadcast.distribute_to_social!
      redirect_to admin_live_broadcast_path(@live_broadcast), notice: "Divulgacao processada."
    end

    private

    def set_live_broadcast
      @live_broadcast = LiveBroadcast.find(params[:id])
    end

    def live_broadcast_params
      params.require(:live_broadcast).permit(
        :recipe_id,
        :title,
        :scheduled_at,
        :youtube_url,
        :status,
        :social_caption
      )
    end
  end
end
