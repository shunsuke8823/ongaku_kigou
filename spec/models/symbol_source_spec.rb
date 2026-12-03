require "rails_helper"

RSpec.describe SymbolSource, type: :model do
  describe "バリデーションチェック" do
    it "正しいデータなら有効" do
      symbol_source = build(:symbol_source)
      expect(symbol_source).to be_valid
    end

    it "musical_symbol_idが空なら無効", :aggregate_failures do
      symbol_source = build(:symbol_source, musical_symbol: nil)
      expect(symbol_source).not_to be_valid
      expect(symbol_source.errors.full_messages).to include("Musical symbol must exist")
    end

    it "source_idが空なら無効", :aggregate_failures do
      symbol_source = build(:symbol_source, source: nil)
      expect(symbol_source).not_to be_valid
      expect(symbol_source.errors.full_messages).to include("Source must exist")
    end

    context "同じ値のデータが既に登録済みの場合" do
      it "musical_symbol_idが違う値なら有効" do
        symbol_source = create(:symbol_source)
        musical_symbol_another = create(:musical_symbol, name: "テヌート")
        symbol_source_another = build(:symbol_source, musical_symbol: musical_symbol_another, source: symbol_source.source)
        expect(symbol_source_another).to be_valid
      end

      it "source_idが違う値なら有効" do
        symbol_source = create(:symbol_source)
        source_another = create(:source, title: "いちばん親切な音楽記号用語事典", author: "轟千尋", publisher: "新星出版社")
        symbol_source_another = build(:symbol_source, musical_symbol: symbol_source.musical_symbol, source: source_another)
        expect(symbol_source_another).to be_valid
      end

      it "全てが同じ値なら無効", :aggregate_failures do
        symbol_source = create(:symbol_source)
        symbol_source_same = build(:symbol_source, musical_symbol: symbol_source.musical_symbol, source: symbol_source.source)
        expect(symbol_source_same).not_to be_valid
        expect(symbol_source_same.errors.full_messages).to include("Musical symbol has already been taken")
      end
    end

    context "pageに値を入れる場合" do
      it "pageが小数点数なら無効", :aggregate_failures do
        symbol_source = build(:symbol_source, page: 1.2)
        expect(symbol_source).not_to be_valid
        expect(symbol_source.errors.full_messages).to include("Page must be an integer")
      end

      it "pageがマイナスの整数なら無効", :aggregate_failures do
        symbol_source = build(:symbol_source, page: -1)
        expect(symbol_source).not_to be_valid
        expect(symbol_source.errors.full_messages).to include("Page must be greater than 0")
      end

      it "pageが0なら無効", :aggregate_failures do
        symbol_source = build(:symbol_source, page: 0)
        expect(symbol_source).not_to be_valid
        expect(symbol_source.errors.full_messages).to include("Page must be greater than 0")
      end

      it "pageがプラスの整数なら有効" do
        symbol_source = build(:symbol_source, page: 1)
        expect(symbol_source).to be_valid
      end

      it "pageが空なら有効" do
        symbol_source = build(:symbol_source, page: nil)
        expect(symbol_source).to be_valid
      end
    end
  end
end
