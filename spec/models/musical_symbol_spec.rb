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
end
