require "rails_helper"

RSpec.describe Source, type: :model do
  describe "バリデーションチェック" do
    it "正しいデータなら有効" do
      source = build(:source)
      expect(source).to be_valid
    end

    it "titleが空なら無効", :aggregate_failures do
      source = build(:source, title: "")
      expect(source).not_to be_valid
      expect(source.errors.full_messages).to include("Title can't be blank")
    end

    it "authorが空なら無効", :aggregate_failures do
      source = build(:source, author: "")
      expect(source).not_to be_valid
      expect(source.errors.full_messages).to include("Author can't be blank")
    end

    it "publisherが空なら無効", :aggregate_failures do
      source = build(:source, publisher: "")
      expect(source).not_to be_valid
      expect(source.errors.full_messages).to include("Publisher can't be blank")
    end

    context "同じ値のデータが既に登録済みの場合" do
      it "titleが違う値なら有効" do
        create(:source)
        source = build(:source, title: "いちばん親切な音楽記号用語事典")
        expect(source).to be_valid
      end

      it "authorが違う値なら有効" do
        create(:source)
        source = build(:source, author: "轟千尋")
        expect(source).to be_valid
      end

      it "publisherが違う値なら有効" do
        create(:source)
        source = build(:source, publisher: "新星出版社")
        expect(source).to be_valid
      end

      it "全てが同じ値なら無効", :aggregate_failures do
        create(:source)
        source = build(:source)
        expect(source).not_to be_valid
        expect(source.errors.full_messages).to include("Title has already been taken")
      end
    end
  end
end
