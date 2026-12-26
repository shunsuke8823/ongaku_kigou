require "rails_helper"

RSpec.describe "Categories", type: :request do
  include Capybara::RSpecMatchers

  let!(:musical_symbol_one) { create(:musical_symbol, name: "one") }
  let!(:musical_symbol_two) { create(:musical_symbol, name: "two") }
  let!(:musical_symbol_three) { create(:musical_symbol, name: "three") }
  let!(:category_one) { create(:category, name: "音部記号", furigana: "おんぶきごう", category_image: "clef.svg", position: 2) }
  let!(:category_two) { create(:category, name: "変化記号", furigana: "へんかきごう", category_image: "accidental.svg", position: 1) }

  before do
    create(:symbol_category, musical_symbol: musical_symbol_one, category: category_one)
    create(:symbol_category, musical_symbol: musical_symbol_two, category: category_one)
    create(:symbol_category, musical_symbol: musical_symbol_three, category: category_two)
  end

  describe "GET /categories" do
    it "カテゴリ名と記号の数が表示される" do
      get categories_path
      expect(response.body).to include(category_one.name, "2こ", category_two.name, "1こ")
    end

    it "カテゴリがpositionの順に並ぶ" do
      get categories_path
      expect(response.body.index(category_two.name)).to be < response.body.index(category_one.name)
    end

    it "カテゴリのカードからカテゴリ別ページへ移動できる" do
      get categories_path
      expect(response.body).to have_link(href: category_path(category_one))
    end

    it "記号がないカテゴリは0こと表示される" do
      create(:category, name: "そのほか", furigana: "そのほか", category_image: "other.svg", position: 3)
      get categories_path
      expect(response.body).to include("そのほか", "0こ")
    end
  end

  describe "GET /categories/:id" do
    it "カテゴリ名・記号の数・記号の名前が表示される" do
      get category_path(category_one)
      expect(response.body).to include(category_one.name, "2この きごうが あるよ", musical_symbol_one.name, musical_symbol_two.name)
    end

    it "ほかのカテゴリの記号は表示されない" do
      get category_path(category_one)
      expect(response.body).not_to include(musical_symbol_three.name)
    end

    it "存在しないカテゴリのIDなら404を返す" do
      get category_path(Category.last.id + 1)
      expect(response).to have_http_status(:missing)
    end

    it "もどるリンクはカテゴリ選択ページへ" do
      get category_path(category_one)
      expect(response.body).to have_link("← もどる", href: "/categories")
    end
  end
end
