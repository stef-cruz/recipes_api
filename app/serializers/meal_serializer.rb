# frozen_string_literal: true

class MealSerializer < ActiveModel::Serializer
  attributes :id, :meal, :thumbnail
end
