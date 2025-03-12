# frozen_string_literal: true

module MilkshakeCategories
  CATEGORIES = {
    classic: 0,
    chocolate: 1,
    fruit: 2,
    vanilla: 3,
    caramel: 4,
    protein: 5,
    vegan: 6,
    nutty: 7,
    exotic: 8
  }.freeze

  def self.options
    CATEGORIES.map { |key, _| [key.to_s.humanize, key] }
  end
end