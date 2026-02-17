# frozen_string_literal: true

class CategorySerializer < ActiveModel::Serializer
  attributes :id, :meal, :thumbnail
end

