require_relative "learn-japanese/version"
require_relative "learn-japanese/lang/hiragana"
require_relative "learn-japanese/lang/katakana"
require_relative "learn-japanese/game/choose"
require_relative "learn-japanese/game/meaning"
require_relative "learn-japanese/game/romaji"
require_relative "learn-japanese/game/short"
require_relative "learn-japanese/game/sound"

module LearnJapanese
  def self.show_version
    puts "#{LearnJapanese::NAME} (version #{LearnJapanese::VERSION})"
  end

  def self.show_help
    puts "Usage: learn-japanese --help"
    exit 0
  end

  def self.choose
    Game::ChooseAnswer.new.run
  end

  def self.hiragana
    Lang::Hiragana.new.show
  end

  def self.katakana
    Lang::Katakana.new.show
  end

  def self.meaning(lang)
    Game::Meaning.new(lang).run
  end

  def self.short
    Game::ShortAnswer.new.run
  end

  def self.sound
    Game::Sound.new.run
  end

  def self.romaji(lang)
    Game::Romaji.new(lang).run
  end
end
