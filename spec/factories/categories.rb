FactoryBot.define do
  factory :category do
    name { "奏法記号" }
    category_image { "playing_method.svg" }
    position { 1 }
    furigana { "そうほうきごう" }
  end
end
