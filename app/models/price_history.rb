class PriceHistory < ApplicationRecord
  belongs_to :fish
  validates :price, numericality: true
end

