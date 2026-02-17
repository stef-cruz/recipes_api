# frozen_string_literal: true

module Api
  module V1
    class CategoriesController < ApplicationController
      def index
        category = params[:c] || params[:category]
        service = CategoriesService.new(category)
        categories = service.category_search

        render json: categories, each_serializer: CategorySerializer, status: :ok
      end

      private

      def category_params
        params.permit(:category)
      end
    end
  end
end
