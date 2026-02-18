# frozen_string_literal: true

class Recipe
  include ActiveModel::Model

  attr_reader :id, :title, :category, :area, :instructions, :thumbnail, :tags, :youtube_link, :ingredients, :source, :image_source, :creative_commons_confirmed, :date_modified

  def initialize(attrs = {})
    @id = attrs[:idMeal]
    @title = attrs[:strMeal]
    @category = attrs[:strCategory]
    @area = attrs[:strArea]
    @instructions = attrs[:strInstructions]
    @thumbnail = attrs[:strMealThumb]
    @tags = attrs[:strTags]
    @youtube_link = attrs[:strYoutube]
    @ingredients = extract_ingredients(attrs)
    @source = attrs[:strSource]
    @image_source = attrs[:strImageSource]
    @creative_commons_confirmed = attrs[:strCreativeCommonsConfirmed]
    @date_modified = attrs[:dateModified]
  end

  def read_attribute_for_serialization(key)
    send(key)
  end

  private

  def extract_ingredients(attrs)
    (1..20).map do |i|
      ingredient = attrs[:"strIngredient#{i}"]
      measure = attrs[:"strMeasure#{i}"]
      next if ingredient.nil? || ingredient.strip.empty?

      "#{measure.strip} #{ingredient.strip}"
    end.compact
  end
end
