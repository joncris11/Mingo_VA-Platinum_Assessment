class AbilitiesController < ApplicationController
    def index
        render json: Ability.all
    end

    def show
        render json: Ability.find(params[:id])
    end

    def create
        ability = Ability.new(ability_params)
        if ability.save
            render json: ability, status: :created
        else
            render json: ability.errors, status: :unprocessable_entity
        end
    end

    def update
        ability = Ability.find(params[:id])
        if ability.update(ability_params)
            render json: ability
        else
            render json: ability.errors, status: :unprocessable_entity
        end
    end

    def destroy
        Ability.find(params[:id]).destroy
        head :no_content
    end

    private

    def ability_params
        params.require(:ability).permit(:name, :description, :power, :pokemon_id)
    end
end
