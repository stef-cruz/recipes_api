require "rails_helper"

RSpec.describe Api::V1::CategoriesController, type: :controller do
  describe "GET #index" do
    let(:page) { 1 }
    let(:per_page) { 10 }
    let(:mock_service) { instance_double(CategoriesService) }

    before do
      allow(CategoriesService).to receive(:new).and_return(mock_service)
    end

    context "with valid category parameter" do
      let(:category) { "Seafood" }
      let(:mock_meals) do
        Kaminari.paginate_array([
          Meal.new(idMeal: "1", strMeal: "Salmon", strMealThumb: "http://example.com/salmon.jpg"),
          Meal.new(idMeal: "2", strMeal: "Tuna", strMealThumb: "http://example.com/tuna.jpg")
        ]).page(page).per(per_page)
      end

      before do
        allow(mock_service).to receive(:search).and_return(mock_meals)
      end

      it "returns recipes for the specified category" do
        get :index, params: { category: category }

        expect(response).to have_http_status(:ok)
        expect(CategoriesService).to have_received(:new).with(category, page: page, per_page: per_page)
        expect(mock_service).to have_received(:search)
      end
    end

    context "with missing category parameter" do
      let(:mock_categories) do
        Kaminari.paginate_array([
          Category.new(idCategory: "1", strCategory: "Seafood", strCategoryThumb: "http://example.com/seafood.jpg"),
          Category.new(idCategory: "2", strCategory: "Meat", strCategoryThumb: "http://example.com/meat.jpg")
        ]).page(page).per(per_page)
      end

      before do
        allow(mock_service).to receive(:list).and_return(mock_categories)
      end

      it "returns all categories" do
        get :index

        expect(response).to have_http_status(:ok)
        expect(CategoriesService).to have_received(:new).with(nil, page: page, per_page: per_page)
        expect(mock_service).to have_received(:list)
      end
    end

    context "with invalid category parameter" do
      let(:category) { "InvalidCategory" }
      let(:empty_collection) { Kaminari.paginate_array([]).page(page).per(per_page) }

      before do
        allow(mock_service).to receive(:search).and_return(empty_collection)
      end

      it "returns an empty array for invalid category" do
        get :index, params: { category: category }

        expect(response).to have_http_status(:ok)
      end
    end

    context "when service raises Faraday::Error during search" do
      let(:category) { "Seafood" }

      before do
        allow(mock_service).to receive(:search).and_raise(Faraday::Error, "Connection timeout")
      end

      it "rescues the error and returns 500 status" do
        get :index, params: { category: category }

        expect(response).to have_http_status(:internal_server_error)
        expect(JSON.parse(response.body)).to eq({ "error" => "API Error" })
      end
    end

    context "when service raises Faraday::Error during list" do
      before do
        allow(mock_service).to receive(:list).and_raise(Faraday::Error, "API unavailable")
      end

      it "rescues the error and returns 500 status" do
        get :index

        expect(response).to have_http_status(:internal_server_error)
        expect(JSON.parse(response.body)).to eq({ "error" => "API Error" })
      end
    end

    context "when category parameter filtering" do
      let(:category) { "Seafood" }
      let(:empty_collection) { Kaminari.paginate_array([]).page(page).per(per_page) }

      before do
        allow(mock_service).to receive(:search).and_return(empty_collection)
      end

      it "filters malicious parameters" do
        get :index, params: { category: category, admin: "true", token: "secret" }

        expect(CategoriesService).to have_received(:new).with(category, page: page, per_page: per_page)
        expect(JSON.parse(response.body)).to eq({ "data" => [], "meta" => {} })
      end
    end
  end
end
