require "rails_helper"

RSpec.describe Api::V1::CategoriesController, type: :controller do
  describe "GET #index" do
    context "with valid category parameter" do
      let(:category) { "Seafood" }
      let(:mock_service) { instance_double(CategoriesService) }
      let(:mock_categories) do
        [
          Category.new(idMeal: "1", strMeal: "Salmon", strMealThumb: "http://example.com/salmon.jpg"),
          Category.new(idMeal: "2", strMeal: "Tuna", strMealThumb: "http://example.com/tuna.jpg")
        ]
      end

      before do
        allow(CategoriesService).to receive(:new).with(category).and_return(mock_service)
        allow(mock_service).to receive(:search).and_return(mock_categories)
      end

      it "returns recipes for the specified category" do
        get :index, params: { category: category }

        expect(response).to have_http_status(:ok)
        expect(CategoriesService).to have_received(:new).with(category)
        expect(mock_service).to have_received(:search)
      end
    end

    context "with missing category parameter" do
      let(:mock_service) { instance_double(CategoriesService) }
      let(:mock_categories) do
        [
          Category.new(idCategory: "1", strCategory: "Seafood", strCategoryThumb: "http://example.com/seafood.jpg"),
          Category.new(idCategory: "2", strCategory: "Meat", strCategoryThumb: "http://example.com/meat.jpg")
        ]
      end

      before do
        allow(CategoriesService).to receive(:new).with(nil).and_return(mock_service)
        allow(mock_service).to receive(:list).and_return(mock_categories)
      end

      it "returns all categories" do
        get :index

        expect(response).to have_http_status(:ok)
        expect(CategoriesService).to have_received(:new).with(nil)
        expect(mock_service).to have_received(:list)
      end
    end

    context "with invalid category parameter" do
      let(:category) { "InvalidCategory" }
      let(:mock_service) { instance_double(CategoriesService) }

      before do
        allow(CategoriesService).to receive(:new).with(category).and_return(mock_service)
        allow(mock_service).to receive(:search).and_return([])
      end

      it "returns an empty array for invalid category" do
        get :index, params: { category: category }

        expect(response).to have_http_status(:ok)
        expect(CategoriesService).to have_received(:new).with(category)
        expect(mock_service).to have_received(:search)
      end
    end
  end
end
