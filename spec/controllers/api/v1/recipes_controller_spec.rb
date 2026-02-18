# frozen_string_literal: true

require "rails_helper"

RSpec.describe Api::V1::RecipesController, type: :controller do
  describe "GET #show" do
    context "with valid recipe ID" do
      let(:recipe_id) { "52772" }
      let(:mock_service) { instance_double(RecipesService) }
      let(:mock_recipe) do
        Recipe.new(
          idMeal: recipe_id,
          strMeal: "Teriyaki Chicken Casserole",
          strCategory: "Chicken",
          strArea: "Japanese",
          strInstructions: "Preheat oven to 350F...",
          strMealThumb: "http://example.com/recipe.jpg",
          strTags: "Casserole,Chicken",
          strYoutube: "http://youtube.com/watch?v=xxx"
        )
      end

      before do
        allow(RecipesService).to receive(:new).with(recipe_id).and_return(mock_service)
        allow(mock_service).to receive(:recipe).and_return([ mock_recipe ])
      end

      it "returns the recipe with 200 status" do
        get :show, params: { id: recipe_id }

        expect(response).to have_http_status(:ok)
        expect(RecipesService).to have_received(:new).with(recipe_id)
        expect(mock_service).to have_received(:recipe)
      end

      it "filters the id parameter" do
        get :show, params: { id: recipe_id, malicious: "param" }

        expect(RecipesService).to have_received(:new).with(recipe_id)
      end
    end

    context "with invalid recipe ID" do
      let(:recipe_id) { "invalid_id" }
      let(:mock_service) { instance_double(RecipesService) }

      before do
        allow(RecipesService).to receive(:new).with(recipe_id).and_return(mock_service)
        allow(mock_service).to receive(:recipe).and_return([])
      end

      it "returns empty array with 200 status" do
        get :show, params: { id: recipe_id }

        expect(response).to have_http_status(:ok)
        expect(RecipesService).to have_received(:new).with(recipe_id)
        expect(mock_service).to have_received(:recipe)
      end
    end

    context "with missing recipe ID" do
      it "does not match the route" do
        expect { get :show }.to raise_error(ActionController::UrlGenerationError)
      end
    end

    context "when service raises an error" do
      let(:recipe_id) { "52772" }
      let(:mock_service) { instance_double(RecipesService) }

      before do
        allow(RecipesService).to receive(:new).with(recipe_id).and_return(mock_service)
        allow(mock_service).to receive(:recipe).and_raise(Faraday::Error, "API Error")
      end

      it "rescues the error and returns 500 status" do
        get :show, params: { id: recipe_id }

        expect(response).to have_http_status(:internal_server_error)
      end
    end
  end
end
