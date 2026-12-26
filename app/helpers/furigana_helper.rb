module FuriganaHelper
  def needs_ruby?(name)
    name.match?(/\p{Han}/)
  end

  def name_with_furigana(name, furigana, rt_class:)
    if needs_ruby?(name)
      name_parts = name.split("・")
      furigana_parts = furigana.split("・")
      if name_parts.size == furigana_parts.size
        rubies = name_parts.zip(furigana_parts).map do |name_part, furigana_part|
          tag.ruby(safe_join([ name_part, tag.rt(furigana_part, class: rt_class) ]), class: "whitespace-nowrap")
        end
        safe_join(rubies, safe_join([ "・", tag.wbr ]))
      else
        tag.ruby(safe_join([ name, tag.rt(furigana, class: rt_class) ]))
      end
    else
      name
    end
  end
end
