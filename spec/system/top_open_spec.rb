require "rails_helper"

RSpec.describe "top_page_open", type: :system do
  describe "visit /" do
    it "アプリ名が表示される" do
      visit "/"
      expect(page).to have_content("かたちではっけん！おんがくきごう♪")
    end
  end
end
