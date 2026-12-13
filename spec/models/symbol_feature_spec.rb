require "rails_helper"

RSpec.describe SymbolFeature, type: :model do
  describe "バリデーションチェック" do
    it "正しいデータなら有効" do
      symbol_feature = build(:symbol_feature)
      expect(symbol_feature).to be_valid
    end

    it "musical_symbol_idが空なら無効", :aggregate_failures do
      symbol_feature = build(:symbol_feature, musical_symbol: nil)
      expect(symbol_feature).not_to be_valid
      expect(symbol_feature.errors.full_messages).to include("Musical symbol must exist")
    end

    it "feature_idが空なら無効", :aggregate_failures do
      symbol_feature = build(:symbol_feature, feature: nil)
      expect(symbol_feature).not_to be_valid
      expect(symbol_feature.errors.full_messages).to include("Feature must exist")
    end

    context "同じ値のデータが既に登録済みの場合" do
      it "musical_symbol_idが違う値なら有効" do
        symbol_feature = create(:symbol_feature)
        musical_symbol_another = create(:musical_symbol, name: "テヌート")
        symbol_feature_another = build(:symbol_feature, musical_symbol: musical_symbol_another, feature: symbol_feature.feature)
        expect(symbol_feature_another).to be_valid
      end

      it "feature_idが違う値なら有効" do
        symbol_feature = create(:symbol_feature)
        feature_another = create(:feature, name: "たて線", feature_image: "vertical_line.svg", position: 2)
        symbol_feature_another = build(:symbol_feature, musical_symbol: symbol_feature.musical_symbol, feature: feature_another)
        expect(symbol_feature_another).to be_valid
      end

      it "全てが同じ値なら無効", :aggregate_failures do
        symbol_feature = create(:symbol_feature)
        symbol_feature_same = build(:symbol_feature, musical_symbol: symbol_feature.musical_symbol, feature: symbol_feature.feature)
        expect(symbol_feature_same).not_to be_valid
        expect(symbol_feature_same.errors.full_messages).to include("Musical symbol has already been taken")
      end
    end
  end
end
