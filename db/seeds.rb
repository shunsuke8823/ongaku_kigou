features = YAML.load_file(Rails.root.join("db", "seeds", "features.yml"))

features.each do |yaml_feature|
  feature = Feature.find_or_initialize_by(name: yaml_feature["name"])
  feature.update!(feature_image: yaml_feature["feature_image"], position: yaml_feature["position"], furigana: yaml_feature["furigana"])
end

categories = YAML.load_file(Rails.root.join("db", "seeds", "categories.yml"))

categories.each do |yaml_category|
  category = Category.find_or_initialize_by(name: yaml_category["name"])
  category.update!(category_image: yaml_category["category_image"], position: yaml_category["position"], furigana: yaml_category["furigana"])
end

sources = YAML.load_file(Rails.root.join("db", "seeds", "sources.yml"))

sources.each do |yaml_source|
  source = Source.find_or_initialize_by(title: yaml_source["title"])
  source.update!(author: yaml_source["author"], publisher: yaml_source["publisher"])
end

musical_symbols = YAML.load_file(Rails.root.join("db", "seeds", "musical_symbols.yml"))

musical_symbols.each do |yaml_musical_symbol|
  musical_symbol = MusicalSymbol.find_or_initialize_by(name: yaml_musical_symbol["name"])
  musical_symbol.update!(
    furigana: yaml_musical_symbol["furigana"],
    symbol_image: yaml_musical_symbol["symbol_image"],
    official_meaning: yaml_musical_symbol["official_meaning"],
    child_meaning: yaml_musical_symbol["child_meaning"],
    playing_point: yaml_musical_symbol["playing_point"]
  )

  yaml_musical_symbol["features"].each do |feature_name|
    feature = Feature.find_by!(name: feature_name)
    SymbolFeature.find_or_create_by!(musical_symbol: musical_symbol, feature: feature)
  end

  yaml_musical_symbol["categories"].each do |category_name|
    category = Category.find_by!(name: category_name)
    SymbolCategory.find_or_create_by!(musical_symbol: musical_symbol, category: category)
  end

  yaml_musical_symbol["sources"].each do |yaml_source|
    source = Source.find_by!(title: yaml_source["title"])
    symbol_source = SymbolSource.find_or_initialize_by(musical_symbol: musical_symbol, source: source)
    symbol_source.update!(page: yaml_source["page"])
  end
end
