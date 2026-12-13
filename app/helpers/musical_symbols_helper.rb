module MusicalSymbolsHelper
  def needs_ruby?(name)
    name.match?(/\p{Han}/)
  end
end
