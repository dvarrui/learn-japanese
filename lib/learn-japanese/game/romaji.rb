#!/usr/bin/env ruby

require_relative "../show"
require_relative "../lang/dictionary"

module Game
  class Romaji
    def initialize(mode, max = 10)
      @mode = mode
      @score = 1
      @max_score = max

      @words = Lang::Dictionary.words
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
      if "spanish".include? @mode
        question_word = spanish
        result_word = hiragana
      else
        question_word = hiragana
        result_word = spanish
      end

      progress = "[ #{@score}/#{@max_score} ]"

      print "#{progress.white} #{question_word.light_yellow}: "
      resp = $stdin.gets.chomp
      exit if resp.empty?

      tabs = " " * 9
      if resp == sounds
        @score += 1
        puts "#{tabs}#{result_word.white}"
        return true
      end
      puts "#{tabs}#{result_word} (#{sounds})".light_red
      false
    end
  end
end
