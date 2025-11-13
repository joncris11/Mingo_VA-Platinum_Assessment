class ElementsController < ApplicationController
    def index
        render json: Element.all
    end

    def show
        render json: Element.find(params[:id])
    end

    def create
        element = Element.new(element_params)
        if element.save
            render json: element, status: :created
        else
            render json: element.errors, status: :unprocessable_entity
        end
    end

    def update
        element = Element.find(params[:id])
        if element.update(element_params)
            render json: element
        else
            render json: element.errors, status: :unprocessable_entity
        end
    end

    def destroy
        Element.find(params[:id]).destroy
        head :no_content
    end

    private

    def element_params
        params.require(:element).permit(:name, :color)
    end
end