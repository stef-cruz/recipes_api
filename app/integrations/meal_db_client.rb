# frozen_string_literal: true

require "faraday"
require "faraday/retry"
require "json"

class MealDbClient
  BASE_URI = "https://www.themealdb.com/api/json/v1/1"

  def search(category:)
    response = connection.get("filter.php", { c: category })
    return nil unless response.success?

    parsed_response = JSON.parse(response.body)
    parsed_response["meals"]
  rescue Faraday::Error
    nil
  end

  def categories
    response = connection.get("categories.php")
    return nil unless response.success?

    parsed_response = JSON.parse(response.body)
    parsed_response["categories"]
  rescue Faraday::Error
    nil
  end

  def recipe(id:)
    response = connection.get("lookup.php", { i: id })
    return nil unless response.success?

    parsed_response = JSON.parse(response.body)
    parsed_response["meals"]
  rescue Faraday::Error
    nil
  end

  private

  def connection
    @connection ||= Faraday.new(url: BASE_URI) do |f|
      f.request :url_encoded
      f.request :retry, max: 3, interval: 0.05, backoff_factor: 2
      f.response :raise_error
      f.adapter Faraday.default_adapter
      f.options.timeout = 10
      f.options.open_timeout = 5
    end
  end
end
