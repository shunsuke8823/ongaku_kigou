require "rails_helper"

RSpec.describe "MusicalSymbols", type: :request do
  include Capybara::RSpecMatchers

  let!(:musical_symbol_one) { create(:musical_symbol, name: "one") }
  let!(:category_one) { create(:category, name: "音部記号", furigana: "おんぶきごう", category_image: "clef.svg") }
  let!(:category_two) { create(:category, name: "変化記号", furigana: "へんかきごう", category_image: "accidental.svg", position: 2) }

  before do
    create(:symbol_category, musical_symbol: musical_symbol_one, category: category_one)
    create(:symbol_category, musical_symbol: musical_symbol_one, category: category_two)
  end

  describe "GET /show" do
    it "returns http success" do
      get musical_symbol_path(musical_symbol_one)
      expect(response).to have_http_status(:success)
    end

    it "音楽記号oneの名前・カテゴリ名・子ども向け説明・弾き方のポイント・正式な意味がHTMLに表示される" do
      get musical_symbol_path(musical_symbol_one)
      expect(response.body).to include(musical_symbol_one.name,
          category_one.name, musical_symbol_one.child_meaning,
          musical_symbol_one.playing_point, musical_symbol_one.official_meaning
      )
    end

    it "音楽記号oneの画像がmainの中に表示される" do
      get musical_symbol_path(musical_symbol_one)
      expect(response.body).to have_css("main svg")
    end

    it "存在しない記号のIDなら404を返す" do
      get musical_symbol_path(MusicalSymbol.last.id + 1)
      expect(response).to have_http_status(:missing)
    end

    it "カテゴリが2つなら「・」で繋いで表示される", :aggregate_failures do
      get musical_symbol_path(musical_symbol_one)
      expect(response.body).to include(category_one.name)
      expect(response.body).to include(category_two.name)
      expect(response.body).to include("</ruby>・<ruby>")
    end
  end

  describe "もどるリンク" do
    context "同じサイトのページから来た場合" do
      it "前のページにもどる" do
        get musical_symbol_path(musical_symbol_one),
            headers: { "Referer" => "http://www.example.com/shape_searches?ids%5B%5D=3" }
        expect(response.body).to have_link("← もどる", href: "http://www.example.com/shape_searches?ids%5B%5D=3")
      end
    end

    context "ほかのサイトから来た場合" do
      it "トップにもどる" do
        get musical_symbol_path(musical_symbol_one),
            headers: { "Referer" => "https://other.example.org/" }
        expect(response.body).to have_link("← もどる", href: root_path)
      end
    end

    context "URLの形になっていないReferrerの場合" do
      it "トップにもどる" do
        get musical_symbol_path(musical_symbol_one),
            headers: { "Referer" => "httpsお試し://www.example.com/shape_searches?ids%5B%5D=3" }
        expect(response.body).to have_link("← もどる", href: root_path)
      end
    end
  end
end
