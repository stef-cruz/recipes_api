# frozen_string_literal: true

require "httparty"

class MealDbClient
  include HTTParty
  base_uri "https://www.themealdb.com/api/json/v1/1/"

  def search_by_category(category)
    response = self.class.get("/filter.php?c=#{category}")
    return nil unless response.success?

    response.parsed_response["meals"]
  end
end
