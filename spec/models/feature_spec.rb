require "rails_helper"

RSpec.describe Feature, type: :model do
  describe "バリデーションチェック" do
    it "正しいデータなら有効" do
      feature = build(:feature)
      expect(feature).to be_valid
    end

    it "nameが空なら無効", :aggregate_failures do
      feature = build(:feature, name: "")
      expect(feature).not_to be_valid
      expect(feature.errors.full_messages).to include("Name can't be blank")
    end

    it "feature_imageが空なら無効", :aggregate_failures do
      feature = build(:feature, feature_image: "")
      expect(feature).not_to be_valid
      expect(feature.errors.full_messages).to include("Feature image can't be blank")
    end

    it "positionが空なら無効", :aggregate_failures do
      feature = build(:feature, position: nil)
      expect(feature).not_to be_valid
      expect(feature.errors.full_messages).to include("Position can't be blank")
    end

    it "furiganaが空なら無効", :aggregate_failures do
      feature = build(:feature, furigana: "")
      expect(feature).not_to be_valid
      expect(feature.errors.full_messages).to include("Furigana can't be blank")
    end

    context "同じ値のデータが既に登録済みの場合" do
      it "nameが登録済みなら無効", :aggregate_failures do
        create(:feature)
        feature = build(:feature, feature_image: "vertical_line.svg", position: 2, furigana: "たてせん")
        expect(feature).not_to be_valid
        expect(feature.errors.full_messages).to include("Name has already been taken")
      end

      it "feature_imageが登録済みなら無効", :aggregate_failures do
        create(:feature)
        feature = build(:feature, name: "たて線", position: 2, furigana: "たてせん")
        expect(feature).not_to be_valid
        expect(feature.errors.full_messages).to include("Feature image has already been taken")
      end

      it "positionが登録済みなら無効", :aggregate_failures do
        create(:feature)
        feature = build(:feature, name: "たて線", feature_image: "vertical_line.svg", furigana: "たてせん")
        expect(feature).not_to be_valid
        expect(feature.errors.full_messages).to include("Position has already been taken")
      end

      it "furiganaが登録済みなら有効" do
        create(:feature)
        feature = build(:feature, name: "たて線", feature_image: "vertical_line.svg", position: 2)
        expect(feature).to be_valid
      end
    end
  end
end
