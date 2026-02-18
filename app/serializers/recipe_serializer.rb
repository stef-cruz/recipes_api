# frozen_string_literal: true

class RecipeSerializer < ActiveModel::Serializer
  attributes :id, :title, :category, :area, :thumbnail, :instructions, :ingredients, :tags, :youtube_link, :source, :image_source, :creative_commons_confirmed, :date_modified
end
