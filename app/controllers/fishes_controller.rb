class FishesController < ApplicationController
  before_action :set_fish, only: [:update]

  def index
    fishes = Fish.includes(:price_histories).all.order(:name)
    render json: fishes.to_json(include: { price_histories: { only: [:price, :created_at] } })
  end

  def create
    fish = Fish.new(fish_params)
    if fish.save
      render json: fish, status: :created
    else
      render json: { errors: fish.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @fish.update(fish_params)
      render json: @fish
    else
      render json: { errors: @fish.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def updated_today
    fishes = Fish.where(updated_at: Date.today.all_day).order(:name)
    render json: fishes
  end

  private

  def set_fish
    @fish = Fish.find(params[:id])
  end

  def fish_params
    params.permit(:name, :price, :available)
  end
end
