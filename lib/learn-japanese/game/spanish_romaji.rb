#!/usr/bin/env ruby

require_relative "../show"
require_relative "../chars/dictionary"

module Game
  class SpanishRomaji
    def initialize(max = 10)
      @score = 1
      @max_score = max

      @words = Chars::Dictionary.words
    end

    def run
      puts "Write Romaji word:"

      while @score < @max_score
        @words.shuffle!
        guess_romaji(@words.first)
      end
    end

    private

    def guess_romaji(data)
      hiragana = data[:hiragana]
      spanish = data[:spanish]
      sounds = data[:sounds]
      progress = "[ #{@score}/#{@max_score} ]"

      print "#{progress.white} #{spanish.light_yellow}: "
      resp = $stdin.gets.chomp
      exit if resp.empty?

      tabs = " " * 9
      if resp == sounds
        @score += 1
        puts "#{tabs}#{hiragana.white}"
        return true
      end
      puts "#{tabs}#{hiragana} (#{sounds})".light_red
      false
    end
  end
end
