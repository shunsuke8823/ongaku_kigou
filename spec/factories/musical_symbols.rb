FactoryBot.define do
  factory :musical_symbol do
    name { "MyString" }
    furigana { "MyString" }
    symbol_image { "MyString" }
    official_meaning { "MyText" }
    child_meaning { "MyText" }
    playing_point { "MyText" }
  end
end
