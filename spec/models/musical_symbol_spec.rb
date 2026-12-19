require "rails_helper"

RSpec.describe MusicalSymbol, type: :model do
  describe "バリデーションチェック" do
    it "正しいデータなら有効" do
      musical_symbol = build(:musical_symbol)
      expect(musical_symbol).to be_valid
    end

    it "nameが空なら無効", :aggregate_failures do
      musical_symbol = build(:musical_symbol, name: "")
      expect(musical_symbol).not_to be_valid
      expect(musical_symbol.errors.full_messages).to include("Name can't be blank")
    end

    it "furiganaが空なら無効", :aggregate_failures do
      musical_symbol = build(:musical_symbol, furigana: "")
      expect(musical_symbol).not_to be_valid
      expect(musical_symbol.errors.full_messages).to include("Furigana can't be blank")
    end

    it "symbol_imageが空なら無効", :aggregate_failures do
      musical_symbol = build(:musical_symbol, symbol_image: "")
      expect(musical_symbol).not_to be_valid
      expect(musical_symbol.errors.full_messages).to include("Symbol image can't be blank")
    end

    it "official_meaningが空なら無効", :aggregate_failures do
      musical_symbol = build(:musical_symbol, official_meaning: "")
      expect(musical_symbol).not_to be_valid
      expect(musical_symbol.errors.full_messages).to include("Official meaning can't be blank")
    end

    it "child_meaningが空なら無効", :aggregate_failures do
      musical_symbol = build(:musical_symbol, child_meaning: "")
      expect(musical_symbol).not_to be_valid
      expect(musical_symbol.errors.full_messages).to include("Child meaning can't be blank")
    end

    it "playing_pointが空なら無効", :aggregate_failures do
      musical_symbol = build(:musical_symbol, playing_point: "")
      expect(musical_symbol).not_to be_valid
      expect(musical_symbol.errors.full_messages).to include("Playing point can't be blank")
    end

    context "同じ名前のデータが既に登録済みの場合" do
      it "nameが登録済みなら無効", :aggregate_failures do
        create(:musical_symbol)
        musical_symbol = build(:musical_symbol)
        expect(musical_symbol).not_to be_valid
        expect(musical_symbol.errors.full_messages).to include("Name has already been taken")
      end
    end
  end

  describe ".with_all_features" do
    let!(:musical_symbol_one) { create(:musical_symbol, name: "one") }
    let!(:musical_symbol_two) { create(:musical_symbol, name: "two") }
    let!(:feature_one) { create(:feature, name: "one", feature_image: "one") }
    let!(:feature_two) { create(:feature, name: "two", feature_image: "two", position: 2) }
    let!(:feature_three) { create(:feature, name: "three", feature_image: "three", position: 3) }

    before do
      musical_symbol_three = create(:musical_symbol, name: "three")
      create(:symbol_feature, musical_symbol: musical_symbol_one, feature: feature_one)
      create(:symbol_feature, musical_symbol: musical_symbol_one, feature: feature_two)
      create(:symbol_feature, musical_symbol: musical_symbol_two, feature: feature_one)
      create(:symbol_feature, musical_symbol: musical_symbol_two, feature: feature_three)
      create(:symbol_feature, musical_symbol: musical_symbol_three, feature: feature_two)
    end

    it "特徴1を選ぶと、記号1と記号2だけが出る" do
      found_symbols = described_class.with_all_features([ feature_one.id ])
      expect(found_symbols).to contain_exactly(musical_symbol_one, musical_symbol_two)
    end

    it "特徴1と特徴2を選ぶと、記号1だけが、重ならずに出る" do
      found_symbols = described_class.with_all_features([ feature_one.id, feature_two.id ])
      expect(found_symbols).to contain_exactly(musical_symbol_one)
    end

    it "特徴2と特徴3を選ぶと、当てはまる記号がない" do
      found_symbols = described_class.with_all_features([ feature_two.id, feature_three.id ])
      expect(found_symbols).to be_empty
    end
  end

  describe ".search_by_name" do
    let!(:staccato) { create(:musical_symbol) }
    let!(:zenkyu) { create(:musical_symbol, name: "全休符", furigana: "ぜんきゅうふ") }
    let!(:with_dot) { create(:musical_symbol, name: "ア・イ", furigana: "あ・い") }
    let!(:with_vu) { create(:musical_symbol, name: "ゔぃ記号", furigana: "ゔぃきごう") }

    it "ひらがなの途中までで、ふりがなに部分一致する" do
      expect(described_class.search_by_name("すたっ")).to contain_exactly(staccato)
    end

    it "カタカナの途中までで、ふりがなに部分一致する" do
      expect(described_class.search_by_name("ゼンキュ")).to contain_exactly(zenkyu)
    end

    it "漢字の途中までで、名前に部分一致する" do
      expect(described_class.search_by_name("全休")).to contain_exactly(zenkyu)
    end

    it "・が無くても、・あり記号に一致する" do
      expect(described_class.search_by_name("あい")).to contain_exactly(with_dot)
    end

    it "カタカナやスペースありでも、・あり記号に一致する", :aggregate_failures do
      expect(described_class.search_by_name("ア・イ")).to contain_exactly(with_dot)
      expect(described_class.search_by_name("あ い")).to contain_exactly(with_dot)
    end

    it "ヴが入っていても、ふりがなに部分一致する" do
      expect(described_class.search_by_name("ヴィ")).to contain_exactly(with_vu)
    end

    it "空の値やnilが入っていたら、一致しない", :aggregate_failures do
      expect(described_class.search_by_name("")).to be_empty
      expect(described_class.search_by_name(nil)).to be_empty
    end

    it "%や_が入っていたら、一致しない", :aggregate_failures do
      expect(described_class.search_by_name("%")).to be_empty
      expect(described_class.search_by_name("_")).to be_empty
    end
  end
end
