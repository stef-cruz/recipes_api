# frozen_string_literal: true

module Api
  module V1
    class CategoriesController < ApplicationController
      def index
        service = CategoriesService.new(params[:category])
        categories = service.category_search

        render json: categories, status: :ok
      end

      private

      def category_params
        params.permit(:category)
      end
    end
  end
end
