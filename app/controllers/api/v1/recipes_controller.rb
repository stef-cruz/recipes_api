# frozen_string_literal: true

module Api
  module V1
    class RecipesController < ApplicationController
      def show
        recipe = service.recipe

        render json: recipe, each_serializer: RecipeSerializer, status: :ok
      rescue Faraday::Error => e
        Rails.logger.error("Recipe API Error: #{e.message}")
        render json: { error: "API Error" }, status: :internal_server_error
      end

      private

      def recipe_id
        params.permit(:id)[:id]
      end

      def service
        @service ||= RecipesService.new(recipe_id)
      end
    end
  end
end
