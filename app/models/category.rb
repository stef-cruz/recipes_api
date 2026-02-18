# frozen_string_literal: true

class Category
  include ActiveModel::Model

  attr_accessor :id, :name, :meal, :thumbnail, :description

  def initialize(attrs = {})
    @id = attrs[:idCategory]
    @name = attrs[:strCategory]
    @meal = attrs[:strMeal]
    @thumbnail = attrs[:strCategoryThumb]
    @description = attrs[:strCategoryDescription]
  end

  def read_attribute_for_serialization(key)
    send(key)
  end
end
