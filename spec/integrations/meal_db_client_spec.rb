require "rails_helper"
require "webmock/rspec"

RSpec.describe MealDbClient do
  describe "#search_by_category" do
    context "with valid category" do
      let(:category) { "Seafood" }
      let(:response_body) {
        {
          "meals" => [
            {
              "strMeal" => "Salmon Prawn Risotto",
              "strMealThumb" => "https://www.themealdb.com/images/media/meals/xxrxux1503070723.jpg",
              "idMeal" => "52823"
            },
            {
              "strMeal" => "Tuna Tartare",
              "strMealThumb" => "https://www.themealdb.com/images/media/meals/g046bb1663577392.jpg",
              "idMeal" => "53078"
            }
          ]
        }
      }

      before do
        stub_request(:get, "https://www.themealdb.com/api/json/v1/1/filter.php")
          .with(query: { "c" => category })
          .to_return(status: 200, body: response_body.to_json, headers: { "Content-Type" => "application/json" })
      end

      it "returns meals for a valid category" do
        result = MealDbClient.new.search_by_category(category)

        expect(result).not_to be_nil
        expect(result.length).to eq(2)
        expect(result[0]["strMeal"]).to eq("Salmon Prawn Risotto")
        expect(result[1]["strMeal"]).to eq("Tuna Tartare")
      end
    end

    context "with invalid category" do
      let(:category) { "InvalidCategory" }

      before do
        stub_request(:get, "https://www.themealdb.com/api/json/v1/1/filter.php")
          .with(query: { "c" => category })
          .to_return(status: 404, body: '{"meals": null}', headers: { "Content-Type" => "application/json" })
      end

      it "returns nil on failed request" do
        result = MealDbClient.new.search_by_category(category)

        expect(result).to be_nil
      end
    end

    context "when no meals found" do
      let(:category) { "Unknown" }
      let(:response_body) { { "meals" => nil } }

      before do
        stub_request(:get, "https://www.themealdb.com/api/json/v1/1/filter.php")
          .with(query: { "c" => category })
          .to_return(status: 200, body: response_body.to_json, headers: { "Content-Type" => "application/json" })
      end

      it "returns nil when meals response is null" do
        result = MealDbClient.new.search_by_category(category)

        expect(result).to be_nil
      end
    end
  end
end
