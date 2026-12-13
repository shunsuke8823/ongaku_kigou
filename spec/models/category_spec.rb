require "rails_helper"

RSpec.describe Category, type: :model do
  describe "バリデーションチェック" do
    it "正しいデータなら有効" do
      category = build(:category)
      expect(category).to be_valid
    end

    it "nameが空なら無効", :aggregate_failures do
      category = build(:category, name: "")
      expect(category).not_to be_valid
      expect(category.errors.full_messages).to include("Name can't be blank")
    end

    it "category_imageが空なら無効", :aggregate_failures do
      category = build(:category, category_image: "")
      expect(category).not_to be_valid
      expect(category.errors.full_messages).to include("Category image can't be blank")
    end

    it "positionが空なら無効", :aggregate_failures do
      category = build(:category, position: nil)
      expect(category).not_to be_valid
      expect(category.errors.full_messages).to include("Position can't be blank")
    end

    it "furiganaが空なら無効", :aggregate_failures do
      category = build(:category, furigana: "")
      expect(category).not_to be_valid
      expect(category.errors.full_messages).to include("Furigana can't be blank")
    end

    context "同じ値のデータが既に登録済みの場合" do
      it "nameが登録済みなら無効", :aggregate_failures do
        create(:category)
        category = build(:category, category_image: "dynamics.svg", position: 2, furigana: "きょうじゃくきごう")
        expect(category).not_to be_valid
        expect(category.errors.full_messages).to include("Name has already been taken")
      end

      it "category_imageが登録済みなら無効", :aggregate_failures do
        create(:category)
        category = build(:category, name: "強弱記号", position: 2, furigana: "きょうじゃくきごう")
        expect(category).not_to be_valid
        expect(category.errors.full_messages).to include("Category image has already been taken")
      end

      it "positionが登録済みなら無効", :aggregate_failures do
        create(:category)
        category = build(:category, name: "強弱記号", category_image: "dynamics.svg", furigana: "きょうじゃくきごう")
        expect(category).not_to be_valid
        expect(category.errors.full_messages).to include("Position has already been taken")
      end

      it "furiganaが登録済みなら有効" do
        create(:category)
        category = build(:category, name: "強弱記号", category_image: "dynamics.svg", position: 2)
        expect(category).to be_valid
      end
    end
  end
end
