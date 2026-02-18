# frozen_string_literal: true

class CategoriesService
  def initialize(query = nil)
    @query = query
    @client = MealDbClient.new
  end

  def search
    response = @client.search(category: @query)
    return [] if response.nil?

    response.map do |meal_data|
      Meal.new(
        idMeal: meal_data["idMeal"],
        strMeal: meal_data["strMeal"],
        strMealThumb: meal_data["strMealThumb"]
      )
    end
  rescue Faraday::Error => e
    Rails.logger.error("Recipe API Error: #{e.message}")
    []
  end

  def list
    response = @client.categories
    return [] if response.nil?

    response.map do |category_data|
      Category.new(
        idCategory: category_data["idCategory"],
        strCategory: category_data["strCategory"],
        strCategoryThumb: category_data["strCategoryThumb"],
        strCategoryDescription: category_data["strCategoryDescription"]
      )
    end
  rescue Faraday::Error => e
    Rails.logger.error("Recipe API Error: #{e.message}")
    []
  end
end
