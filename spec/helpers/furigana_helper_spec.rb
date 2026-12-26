require "rails_helper"

RSpec.describe FuriganaHelper, type: :helper do
  describe "#name_with_furigana" do
    it "名前とふりがなの「・」の数が同じなら、かたまりごとの ruby に分かれる" do
      result = helper.name_with_furigana("1番かっこ・2番かっこ", "いちばんかっこ・にばんかっこ", rt_class: "text-xs")
      expect(result).to include("</ruby>・<wbr><ruby")
    end

    it "「・」の数がちがうなら、1 つの ruby のまま" do
      result = helper.name_with_furigana("1番かっこ・2番かっこ", "いちばんかっこにばんかっこ", rt_class: "text-xs")
      expect(result).not_to include("・<wbr>")
    end

    it "漢字がない名前は、そのまま返す" do
      result = helper.name_with_furigana("ダ・カーポ", "だ・かーぽ", rt_class: "text-xs")
      expect(result).to eq("ダ・カーポ")
    end
  end
end
