require "rails_helper"

RSpec.describe FeaturesHelper, type: :helper do
  describe "#toggle_feature_ids" do
    it "まだ選んでいない特徴のIDが渡されたら、その特徴のIDが配列に足される" do
      result = helper.toggle_feature_ids([ 1, 2 ], 3)
      expect(result).to eq([ 1, 2, 3 ])
    end

    it "既に選んでいる特徴のIDが渡されたら、その特徴のIDが配列から外れる" do
      result = helper.toggle_feature_ids([ 1, 2 ], 2)
      expect(result).to eq([ 1 ])
    end
  end
end
