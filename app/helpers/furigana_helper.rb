module FuriganaHelper
  def needs_ruby?(name)
    name.match?(/\p{Han}/)
  end

  def name_with_furigana(name, furigana, rt_class:)
    if needs_ruby?(name)
      tag.ruby(safe_join([ name, tag.rt(furigana, class: rt_class) ]))
    else
      name
    end
  end
end
