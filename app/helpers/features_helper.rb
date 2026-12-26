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

  def toggle_feature_ids(selected_feature_ids, feature_id)
    selected = selected_feature_ids.include?(feature_id)
    if selected
      selected_feature_ids - [ feature_id ]
    else
      selected_feature_ids + [ feature_id ]
    end
  end
end
