class PokemonElement < ApplicationRecord
  belongs_to :pokemon
  belongs_to :element
end
