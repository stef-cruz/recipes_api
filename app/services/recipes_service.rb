# frozen_string_literal: true

class RecipesService
  def initialize(query = nil)
    @query = query
    @client = MealDbClient.new
  end

  def recipe
    response = @client.recipe(id: @query)
    return [] if response.nil?

    response.map do |meal_data|
      Recipe.new(
        idMeal: meal_data["idMeal"],
        strMeal: meal_data["strMeal"],
        strCategory: meal_data["strCategory"],
        strArea: meal_data["strArea"],
        strInstructions: meal_data["strInstructions"],
        strMealThumb: meal_data["strMealThumb"],
        strTags: meal_data["strTags"],
        strYoutube: meal_data["strYoutube"],
        strIngredient1: meal_data["strIngredient1"],
        strIngredient2: meal_data["strIngredient2"],
        strIngredient3: meal_data["strIngredient3"],
        strIngredient4: meal_data["strIngredient4"],
        strIngredient5: meal_data["strIngredient5"],
        strIngredient6: meal_data["strIngredient6"],
        strIngredient7: meal_data["strIngredient7"],
        strIngredient8: meal_data["strIngredient8"],
        strIngredient9: meal_data["strIngredient9"],
        strIngredient10: meal_data["strIngredient10"],
        strIngredient11: meal_data["strIngredient11"],
        strIngredient12: meal_data["strIngredient12"],
        strIngredient13: meal_data["strIngredient13"],
        strIngredient14: meal_data["strIngredient14"],
        strIngredient15: meal_data["strIngredient15"],
        strIngredient16: meal_data["strIngredient16"],
        strIngredient17: meal_data["strIngredient17"],
        strIngredient18: meal_data["strIngredient18"],
        strIngredient19: meal_data["strIngredient19"],
        strIngredient20: meal_data["strIngredient20"],
        strMeasure1: meal_data["strMeasure1"],
        strMeasure2: meal_data["strMeasure2"],
        strMeasure3: meal_data["strMeasure3"],
        strMeasure4: meal_data["strMeasure4"],
        strMeasure5: meal_data["strMeasure5"],
        strMeasure6: meal_data["strMeasure6"],
        strMeasure7: meal_data["strMeasure7"],
        strMeasure8: meal_data["strMeasure8"],
        strMeasure9: meal_data["strMeasure9"],
        strMeasure10: meal_data["strMeasure10"],
        strMeasure11: meal_data["strMeasure11"],
        strMeasure12: meal_data["strMeasure12"],
        strMeasure13: meal_data["strMeasure13"],
        strMeasure14: meal_data["strMeasure14"],
        strMeasure15: meal_data["strMeasure15"],
        strMeasure16: meal_data["strMeasure16"],
        strMeasure17: meal_data["strMeasure17"],
        strMeasure18: meal_data["strMeasure18"],
        strMeasure19: meal_data["strMeasure19"],
        strMeasure20: meal_data["strMeasure20"],
        strSource: meal_data["strSource"],
        strImageSource: meal_data["strImageSource"],
        strCreativeCommonsConfirmed: meal_data["strCreativeCommonsConfirmed"],
        dateModified: meal_data["dateModified"]
      )
    end
  rescue Faraday::Error => e
    Rails.logger.error("Recipe API Error: #{e.message}")
    []
  end
end
