require "colorize"
require_relative "../show"
require_relative "../lang/dictionary"
require_relative "../lang/hiragana"

module Game
  class Sound
    def initialize
      @hiragana = Lang::Hiragana.new
    end

    # def to_hiragana(sounds)
    #   hiragana = @hiragana.romaji_to_japanese(sounds)
    #   sound = sounds.join
    #   notfound = {sounds: sound, hiragana: hiragana, spanish: "?"}

    #   words = Lang::Dictionary.words
    #   words.select { it[:sounds] == sound }[0] || notfound
    # end

    def to_japanese(sounds)
      hiragana = @hiragana.romaji_to_japanese(sounds)
      sound = sounds.join
      notfound = {sounds: sound, hiragana: hiragana, spanish: "?"}

      words = Lang::Dictionary.words
      words.select { it[:sounds] == sound }[0] || notfound
    end

    def run
      puts "Example: a i => あい （amor - ái）".white

      loop do
        print "\nWrite sounds ? ".light_yellow
        sounds = $stdin.gets.chomp.split
        return if sounds.empty?

        word = to_japanese(sounds)
        print "Japanese    => ".white
        puts word[:hiragana]
        print "Spanish     => ".white
        puts word[:spanish]
        print "Romaji      => ".white
        puts word[:sounds]
      end
    end
  end
end
