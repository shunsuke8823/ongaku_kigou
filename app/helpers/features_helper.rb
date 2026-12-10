module FeaturesHelper
  def button_label(furigana)
    if furigana.end_with?("せん")
      furigana.delete_suffix("せん") + "\n" + "せん"
    elsif furigana.end_with?("もじ")
      furigana.delete_suffix("もじ") + "\n" + "もじ"
    else
      furigana
    end
  end
end
