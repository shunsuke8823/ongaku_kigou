require "rails_helper"

RSpec.describe SymbolCategory, type: :model do
  describe "バリデーションチェック" do
    it "正しいデータなら有効" do
      symbol_category = build(:symbol_category)
      expect(symbol_category).to be_valid
    end

    it "musical_symbol_idが空なら無効", :aggregate_failures do
      symbol_category = build(:symbol_category, musical_symbol: nil)
      expect(symbol_category).not_to be_valid
      expect(symbol_category.errors.full_messages).to include("Musical symbol must exist")
    end

    it "category_idが空なら無効", :aggregate_failures do
      symbol_category = build(:symbol_category, category: nil)
      expect(symbol_category).not_to be_valid
      expect(symbol_category.errors.full_messages).to include("Category must exist")
    end

    context "同じ値のデータが既に登録済みの場合" do
      it "musical_symbol_idが違う値なら有効" do
        symbol_category = create(:symbol_category)
        musical_symbol_another = create(:musical_symbol, name: "テヌート")
        symbol_category_another = build(:symbol_category, musical_symbol: musical_symbol_another, category: symbol_category.category)
        expect(symbol_category_another).to be_valid
      end

      it "category_idが違う値なら有効" do
        symbol_category = create(:symbol_category)
        category_another = create(:category, name: "強弱記号", category_image: "dynamics.svg", position: 2, furigana: "きょうじゃくきごう")
        symbol_category_another = build(:symbol_category, musical_symbol: symbol_category.musical_symbol, category: category_another)
        expect(symbol_category_another).to be_valid
      end

      it "全てが同じ値なら無効", :aggregate_failures do
        symbol_category = create(:symbol_category)
        symbol_category_same = build(:symbol_category, musical_symbol: symbol_category.musical_symbol, category: symbol_category.category)
        expect(symbol_category_same).not_to be_valid
        expect(symbol_category_same.errors.full_messages).to include("Musical symbol has already been taken")
      end
    end
  end
end
