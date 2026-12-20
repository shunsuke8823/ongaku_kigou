require "rails_helper"

RSpec.describe "static_pages", type: :request do
  include Capybara::RSpecMatchers

  describe "GET /" do
    it "h1にアプリ名が2行とも表示される", :aggregate_failures do
      get "/"
      expect(response.body).to have_css("h1", text: "かたちで はっけん！")
      expect(response.body).to have_css("h1", text: "おんがくきごう♪")
    end

    it "「かたちで さがす」リンクに、形検索ページのリンクが入っている" do
      get "/"
      expect(response.body).to have_link("かたちで さがす", href: shape_searches_path)
    end

    it "「ぜんぶの きごうを みる」リンクに、記号一覧ページのリンクが入っている" do
      get "/"
      expect(response.body).to have_link("ぜんぶの きごうを みる", href: categories_path)
    end

    it "名前検索フォームが表示される" do
      get "/"
      expect(response.body).to have_field("なまえで さがす")
    end
  end
end
