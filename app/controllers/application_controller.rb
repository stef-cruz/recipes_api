class ApplicationController < ActionController::API
  def page_param
    params.fetch(:page, 1).to_i
  end

  def per_page_param
    params.fetch(:per_page, 10).to_i
  end

  def paginated_response(collection, serializer)
    {
      data: ActiveModelSerializers::SerializableResource.new(
        collection,
        each_serializer: serializer
      ).serializable_hash,
      meta: pagination_meta(collection)
    }
  end

  def pagination_meta(collection)
    return {} if collection.blank?

    {
      total_count: collection.respond_to?(:total_count) ? collection.total_count : collection.size,
      total_pages: collection.respond_to?(:total_pages) ? collection.total_pages : 1,
      current_page: collection.respond_to?(:current_page) ? collection.current_page : 1,
      per_page: collection.respond_to?(:limit_value) ? collection.limit_value : collection.size
    }
  end
end
