require "thor"
require_relative "../learn-japanese"

class CLI < Thor
  map ["h", "-h", "--help"] => "help"

  map ["v", "-v", "--version"] => "version"
  desc "version", "Show the program version"
  def version
    LearnJapanese.show_version
  end

  map ["ch", "-ch", "--choose"] => "choose"
  desc "choose", "Choose the right answer"
  def choose
    LearnJapanese.choose
  end

  map ["hi", "-hi", "--hiragana"] => "hiragana"
  desc "hiragana", "Show the Hiragana syllabary"
  def hiragana
    LearnJapanese.hiragana
  end

  map ["ka", "-ka", "--katakana"] => "katakana"
  desc "katakana", "Show the Katakana syllabary"
  def katakana
    LearnJapanese.katakana
  end

  map ["s", "-s", "--short"] => "short"
  desc "short", "Write right answer"
  def short
    LearnJapanese.short
  end

  map ["so", "-so", "--sound"] => "sound"
  desc "sound", "Util: Write sounds and show Hiragana"
  def sound
    LearnJapanese.sound
  end

  map ["m", "-m", "--meaning"] => "meaning"
  desc "meaning", "Choose the right meaning"
  option :lang,
    type: :string,
    default: "hiragana",
    aliases: "-l",
    desc: "Language: hiragana or spanish"
  def meaning
    lang = options[:lang].to_s.downcase
    LearnJapanese.meaning(lang)
  end

  map ["r", "-r", "--romanji"] => "romaji"
  desc "romaji", "Write Romaji for every word"
  option :lang,
    type: :string,
    default: "hiragana",
    aliases: "-l",
    desc: "Language: hiragana or spanish"
  def romaji
    lang = options[:lang].to_s.downcase
    LearnJapanese.romaji(lang)
  end
end

CLI.start(ARGV)
