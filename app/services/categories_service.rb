# frozen_string_literal: true

class CategoriesService
  def initialize(query = nil, page: 1, per_page: 10)
    @query = query
    @page = page
    @per_page = per_page
    @client = MealDbClient.new
  end

  def search
    response = @client.search(category: @query)
    meals = response&.map do |meal_data|
      Meal.new(
        idMeal: meal_data["idMeal"],
        strMeal: meal_data["strMeal"],
        strMealThumb: meal_data["strMealThumb"]
      )
    end
    paginate(meals)
  rescue Faraday::Error => e
    Rails.logger.error("Recipe API Error: #{e.message}")
    paginate([])
  end

  def list
    response = @client.categories
    categories = response&.map do |category_data|
      Category.new(
        idCategory: category_data["idCategory"],
        strCategory: category_data["strCategory"],
        strCategoryThumb: category_data["strCategoryThumb"],
        strCategoryDescription: category_data["strCategoryDescription"]
      )
    end
    paginate(categories)
  rescue Faraday::Error => e
    Rails.logger.error("Recipe API Error: #{e.message}")
    paginate([])
  end

  private

  def paginate(collection)
    Kaminari.paginate_array(collection || []).page(@page).per(@per_page)
  end
end
