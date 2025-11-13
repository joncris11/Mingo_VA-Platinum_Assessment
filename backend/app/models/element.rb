class Element < ApplicationRecord
    has_many :pokemon_elements
    has_many :pokemons, through: :pokemon_elements
end
