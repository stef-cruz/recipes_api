# frozen_string_literal: true

class CategoriesService
  def initialize(query)
    @query = query
    @client = MealDbClient.new
  end

  def category_search
    response = @client.search_by_category(@query)
    return [] if response.nil?

    response.map do |meal_data|
      Category.new(
        idMeal: meal_data["idMeal"],
        strMeal: meal_data["strMeal"],
        strMealThumb: meal_data["strMealThumb"]
      )
    end
  rescue Faraday::Error => e
    Rails.logger.error("Recipe API Error: #{e.message}")
    []
  end
end
