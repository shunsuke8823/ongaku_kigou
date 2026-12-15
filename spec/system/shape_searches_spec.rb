require "rails_helper"

RSpec.describe "ShapeSearches", type: :system do
  let!(:musical_symbol_one) { create(:musical_symbol, name: "one") }
  let!(:musical_symbol_two) { create(:musical_symbol, name: "two") }
  let!(:feature_one) { create(:feature, name: "点", furigana: "てん", feature_image: "dot.svg") }
  let!(:feature_two) { create(:feature, name: "四角", furigana: "しかく", feature_image: "square.svg", position: 2) }
  let!(:feature_three) { create(:feature, name: "数字", furigana: "すうじ", feature_image: "number.svg", position: 3) }

  before do
    musical_symbol_three = create(:musical_symbol, name: "three")
    create(:symbol_feature, musical_symbol: musical_symbol_one, feature: feature_one)
    create(:symbol_feature, musical_symbol: musical_symbol_one, feature: feature_two)
    create(:symbol_feature, musical_symbol: musical_symbol_two, feature: feature_one)
    create(:symbol_feature, musical_symbol: musical_symbol_two, feature: feature_three)
    create(:symbol_feature, musical_symbol: musical_symbol_three, feature: feature_two)
  end

  it "てんを選ぶと、oneとtwoだけが出る" do
    visit "/shape_searches"
    click_link "てん"
    expect(page).to have_content("one")
    expect(page).to have_content("two")
    expect(page).to have_no_content("three")
  end

  it "てんとしかくを選ぶと、oneだけが、重ならずに出る" do
    visit "/shape_searches"
    click_link "てん"
    expect(page).to have_no_content("まだ えらんで いないよ")
    click_link "しかく"
    expect(page).to have_content("one", count: 1)
    expect(page).to have_no_content("two")
    expect(page).to have_no_content("three")
  end

  it "しかくとすうじを選ぶと、当てはまる記号がない" do
    visit "/shape_searches"
    click_link "しかく"
    expect(page).to have_no_content("まだ えらんで いないよ")
    click_link "すうじ"
    expect(page).to have_content("みつからなかったよ！")
    expect(page).to have_no_content("one")
    expect(page).to have_no_content("two")
    expect(page).to have_no_content("three")
  end

  it "てんとしかくを選び、しかくだけ外すとoneとtwoだけが出る" do
    visit "/shape_searches"
    click_link "てん"
    expect(page).to have_no_content("まだ えらんで いないよ")
    click_link "しかく"
    expect(page).to have_no_content("two")
    click_link "しかくを はずす"
    expect(page).to have_content("one")
    expect(page).to have_content("two")
    expect(page).to have_no_content("three")
  end

  it "しかくとすうじの順で選び、最後のすうじを外すとoneとthreeだけが出る" do
    visit "/shape_searches"
    click_link "しかく"
    expect(page).to have_no_content("まだ えらんで いないよ")
    click_link "すうじ"
    expect(page).to have_content("みつからなかったよ！")
    click_link(text: "すうじを はずす")
    expect(page).to have_content("one")
    expect(page).to have_content("three")
    expect(page).to have_no_content("two")
  end

  it "すうじを選択してリロードすると、twoだけが出る" do
    visit "/shape_searches"
    click_link "すうじ"
    expect(page).to have_no_content("まだ えらんで いないよ")
    page.refresh
    expect(page).to have_content("two")
    expect(page).to have_no_content("one")
    expect(page).to have_no_content("three")
  end

  it "URLにしかくとすうじと未登録のIDを入れると、0件表示とすうじを はずすが表示される" do
    visit shape_searches_path(feature_ids: [ feature_two.id, feature_three.id, Feature.last.id + 1 ])
    expect(page).to have_content("みつからなかったよ！")
    expect(page).to have_content("すうじを はずす")
  end

  it "てんとしかくを選び、戻るボタンを2回押すと未選択画面が表示される" do
    skip "最初のgo_back後のhave_content(two)で20回に1回落ちるのでスキップ、#96で対応"
    visit "/shape_searches"
    click_link "てん"
    expect(page).to have_no_content("まだ えらんで いないよ")
    click_link "しかく"
    expect(page).to have_current_path(shape_searches_path(feature_ids: [ feature_one.id, feature_two.id ]))
    expect(page).to have_no_content("two")
    page.go_back
    expect(page).to have_current_path(shape_searches_path(feature_ids: [ feature_one.id ]))
    expect(page).to have_content("two")
    page.go_back
    expect(page).to have_content("まだ えらんで いないよ")
  end
end
