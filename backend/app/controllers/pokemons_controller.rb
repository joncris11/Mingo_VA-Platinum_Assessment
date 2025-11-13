class PokemonsController < ApplicationController
    # GET /pokemons
    def index
        pokemons = Pokemon.all
        render json: pokemons.to_json(include: [:abilities, :elements])
    end

    # GET /pokemons/:id
    def show
        pokemon = Pokemon.find(params[:id])
        render json: pokemon.to_json(include: [:abilities, :elements])
    end

    # POST /pokemons
    def create
        pokemon = Pokemon.new(pokemon_params)
        if pokemon.save
            render json: pokemon, status: :created
        else
            render json: pokemon.errors, status: :unprocessable_entity
        end
    end

    # PATCH/PUT /pokemons/:id
    def update
        pokemon = Pokemon.find(params[:id])
        if pokemon.update(pokemon_params)
            render json: pokemon
        else
            render json: pokemon.errors, status: :unprocessable_entity
        end
    end

    # DELETE /pokemons/:id
    def destroy
        pokemon = Pokemon.find(params[:id])
        pokemon.destroy
        head :no_content
    end

    private

    # Allow associated abilities to be linked
    def pokemon_params
        params.require(:pokemon).permit(:name, :image_url, :hp, :element_id, ability_ids: [])
    end
end