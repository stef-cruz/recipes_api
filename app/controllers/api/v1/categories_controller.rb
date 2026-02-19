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

        render json: paginated_response(categories, serializer), status: :ok
      rescue Faraday::Error => e
        Rails.logger.error("Recipe API Error: #{e.message}")
        render json: { error: "API Error" }, status: :internal_server_error
      end

      private

      def category_param
        params.permit(:category)[:category]
      end

      def service
        @service ||= CategoriesService.new(category_param, page: page_param, per_page: per_page_param)
      end
    end
  end
end
