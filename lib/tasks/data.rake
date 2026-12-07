namespace :data do
  desc "音楽記号データの整合性チェック"
  task musical_symbol_check: [ :environment ] do
    violations = []

    musical_symbols = MusicalSymbol.includes([ :features, :categories, :sources ])
    musical_symbols.each do |musical_symbol|
      if musical_symbol.features.empty?
        violations << "#{musical_symbol.name}: 特徴は1つ以上登録してください"
      end

      if musical_symbol.categories.empty?
        violations << "#{musical_symbol.name}: カテゴリーは1つ以上登録してください"
      end

      if musical_symbol.sources.size < 2
        violations << "#{musical_symbol.name}: 参考資料は2つ以上登録してください"
      end
    end

    if violations.empty?
      puts "違反はありません"
    else
      puts violations
      abort("違反が#{violations.count}件ありました")
    end
  end
end
