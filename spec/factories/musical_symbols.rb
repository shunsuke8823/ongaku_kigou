FactoryBot.define do
  factory :musical_symbol do
    name { "スタッカート" }
    furigana { "すたっかーと" }
    symbol_image { "staccato.svg" }
    official_meaning { "音を短く切って弾く" }
    child_meaning { "音をみじかく切ってね、のしるし" }
    playing_point { "ボールがはねるように、ポンッとゆびをはなそう" }
  end
end
