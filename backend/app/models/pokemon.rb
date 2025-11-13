class Pokemon < ApplicationRecord
  has_many :pokemon_elements
  has_many :elements, through: :pokemon_elements
  has_many :abilities
end
