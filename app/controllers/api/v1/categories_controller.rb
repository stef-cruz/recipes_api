# frozen_string_literal: true

module Api
  module V1
    class CategoriesController < ApplicationController
      def index
        categories, serializer =
          if category_param.present?
             [ service.search, MealSerializer ]
          else
             [ service.list, CategorySerializer ]
          end

        render json: categories, each_serializer: serializer, status: :ok
      rescue Faraday::Error => e
        Rails.logger.error("Recipe API Error: #{e.message}")
        render json: { error: "API Error" }, status: :internal_server_error
      end

      private

      def category_param
        params.permit(:category)[:category]
      end

      def service
        @service ||= CategoriesService.new(category_param)
      end
    end
  end
end
