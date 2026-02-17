# frozen_string_literal: true

class Category
  include ActiveModel::Model

  attr_accessor :id, :meal, :thumbnail

  def initialize(attrs = {})
    @id = attrs[:idMeal]
    @meal = attrs[:strMeal]
    @thumbnail = attrs[:strMealThumb]
  end

  def read_attribute_for_serialization(key)
    send(key)
  end
end
