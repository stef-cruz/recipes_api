# frozen_string_literal: true

class Category
  attr_reader :id, :meal, :thumbnail

  def initialize(attrs = {})
    @id = attrs[:idMeal]
    @meal = attrs[:strMeal]
    @thumbnail = attrs[:strMealThumb]
  end
end
