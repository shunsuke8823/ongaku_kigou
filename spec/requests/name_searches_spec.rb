require "rails_helper"

RSpec.describe "NameSearches", type: :request do
  include Capybara::RSpecMatchers

  let!(:staccato) { create(:musical_symbol) }
  let!(:forte) { create(:musical_symbol, name: "フォルテ", furigana: "ふぉるて", symbol_image: "forte.svg") }

  describe "GET /name_searches" do
    it "検索する前は、たとえばの名前のリンクが表示される", :aggregate_failures do
      get name_searches_path
      expect(response.body).to include("たとえば こんな なまえ")
      expect(response.body).to have_link(href: name_searches_path(q: "すたっかーと"))
    end

    it "スペースだけで検索すると、検索前と同じ画面が表示される", :aggregate_failures do
      get name_searches_path, params: { q: "   " }
      expect(response.body).to include("たとえば こんな なまえ")
      expect(response.body).to have_link(href: name_searches_path(q: "すたっかーと"))
    end

    it "「すたっ」で検索すると、見つかった記号数とスタッカートのみが表示される", :aggregate_failures do
      get name_searches_path, params: { q: "すたっ" }
      expect(response.body).to have_css("h2", text: "みつかった きごう 1こ")
      expect(response.body).to include(staccato.name)
      expect(response.body).not_to include(forte.name)
    end

    it "「すたっ」で検索した後、入力欄に「すたっ」の文字が残る" do
      get name_searches_path, params: { q: "すたっ" }
      expect(response.body).to have_field("q", with: "すたっ")
    end

    it "「どれみ」で検索すると、0件表示の画面が表示される", :aggregate_failures do
      get name_searches_path, params: { q: "どれみ" }
      expect(response.body).to include("みつからなかったよ")
      expect(response.body).to have_link(href: shape_searches_path)
      expect(response.body).to have_link(href: categories_path)
    end
  end
end
