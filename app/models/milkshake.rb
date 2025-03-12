# frozen_string_literal: true

class Milkshake < ApplicationRecord
  has_one_attached :image
  validates :name, presence: true
  validates :category, presence: true
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :image, presence: true
  validates :vegetarian, inclusion: { in: [ true, false ] }

  CATEGORIES = %w[Classic Chocolate Fruit Vanilla Caramel Protein Vegan Nutty Exotic].freeze
end
