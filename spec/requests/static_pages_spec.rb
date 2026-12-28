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

    it "「つかいかた」リンクに、つかいかたページのリンクが入っている" do
      get "/"
      expect(response.body).to have_link("つかいかた", href: how_to_use_path)
    end

    it "「利用規約」リンクに、利用規約ページのリンクが入っている" do
      get "/"
      expect(response.body).to have_link("利用規約", href: terms_path)
    end

    it "「プライバシーポリシー」リンクに、プライバシーポリシーページのリンクが入っている" do
      get "/"
      expect(response.body).to have_link("プライバシーポリシー", href: privacy_path)
    end
  end

  describe "GET /how_to_use" do
    it "h1に「つかいかた」が表示される" do
      get "/how_to_use"
      expect(response.body).to have_css("h1", text: "つかいかた")
    end
  end

  describe "GET /terms" do
    it "h1に「利用規約」が表示される" do
      get "/terms"
      expect(response.body).to have_css("h1", text: "利用規約")
    end

    it "「プライバシーポリシー」リンクに、プライバシーポリシーのリンクが入っている" do
      get "/terms"
      expect(response.body).to have_css("main a[href='#{privacy_path}']", text: "プライバシーポリシー")
    end
  end

  describe "GET /privacy" do
    it "h1に「プライバシーポリシー」が表示される" do
      get "/privacy"
      expect(response.body).to have_css("h1", text: "プライバシーポリシー")
    end
  end
end
