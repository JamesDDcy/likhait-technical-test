require 'rails_helper'

RSpec.describe "Api::Categories", type: :request do
  describe "GET /api/categories" do
    let!(:food) { Category.create!(name: "Food", emoji: "🍔") }
    let!(:transport) { Category.create!(name: "Transport", emoji: "🚗") }
    let!(:supplies) { Category.create!(name: "Supplies", emoji: "📦") }

    it "returns all categories" do
      get "/api/categories"

      expect(response).to have_http_status(:success)
      json = JSON.parse(response.body)
      expect(json.length).to eq(3)
      expect(json.map { |c| c["name"] }).to include("Food", "Transport", "Supplies")
    end

    it "returns categories in alphabetical order" do
      get "/api/categories"

      json = JSON.parse(response.body)
      expect(json.map { |c| c["name"] }).to eq([ "Food", "Supplies", "Transport" ])
    end
  end

  describe "POST /api/categories" do
    context "with valid parameters" do
      let(:valid_params) do
        {
          category: {
            name: "Gadgets",
            emoji: "🛍️"
          }
        }
      end

      it "creates a new category" do
        expect {
          post "/api/categories", params: valid_params, as: :json
        }.to change(Category, :count).by(1)

        expect(response).to have_http_status(:created)
        json = JSON.parse(response.body)
        expect(json["name"]).to eq("Gadgets")
        expect(json["emoji"]).to eq("🛍️")
      end

      it "uses default emoji when emoji is blank" do
        expect {
          post "/api/categories", params: { category: { name: "Office", emoji: "" } }, as: :json
        }.to change(Category, :count).by(1)

        expect(response).to have_http_status(:created)
        json = JSON.parse(response.body)
        expect(json["emoji"]).to eq("📦")
      end
    end

    context "with invalid parameters" do
      it "with empty name" do
        invalid_params = {
          category: {
            name: ""
          }
        }

        expect {
          post "/api/categories", params: invalid_params, as: :json
        }.not_to change(Category, :count)

        expect(response).to have_http_status(:unprocessable_content)
      end

      it "with duplicate name" do
        Category.create!(name: "Food")
        duplicate_params = { category: { name: "Food" } }

        expect {
          post "/api/categories", params: duplicate_params, as: :json
        }.not_to change(Category, :count)

        expect(response).to have_http_status(:unprocessable_content)
      end
    end
  end
end
