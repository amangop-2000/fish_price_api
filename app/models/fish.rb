class Fish < ApplicationRecord
  has_many :price_histories, dependent: :destroy

  validates :name, presence: true
  validates :price, numericality: true

  before_update :record_price_change

  private

  def record_price_change
    if will_save_change_to_price?
      price_histories.create(price: price_was)
    end
  end
end
