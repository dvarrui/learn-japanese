#!/usr/bin/env ruby

require_relative "../show"
require_relative "../lang/dictionary"

module Game
  class Meaning
    def initialize(mode, max = 10)
      @mode = mode
      @score = 1
      @max_score = max

      @words = Lang::Dictionary.words
    end

    def run
      data = @words.clone

      while @score < @max_score
        data.shuffle!
        guess_meaning(data)
      end
    end

    private

    def guess_meaning(data)
      hiragana_list = data.map { it[:hiragana] }
      spanish_list = data.map { it[:spanish] }
      sounds_list = data.map { it[:sounds] }
      if "spanish".include? @mode
        question_list = spanish_list
        result_list = hiragana_list
      else
        question_list = hiragana_list
        result_list = spanish_list
      end
      options = result_list[0, 4]
      options.shuffle!
      options.insert(0, "*")
      good = options.find_index(result_list[0])

      progress = "[ #{@score}/#{@max_score} ]"

      puts "Choose the right meaning:"
      puts "         1. #{options[1]}"
      puts "         2. #{options[2]}"
      puts "         3. #{options[3]}"
      puts "         4. #{options[4]}"
      print "#{progress.white} #{question_list[0].light_yellow}: "

      resp = $stdin.gets.chomp.to_i
      exit if resp.zero?

      tabs = " " * 9
      feedback = "#{question_list[0]} #{sounds_list[0]} (#{result_list[0]})"
      if resp == good
        @score += 1
        puts "#{tabs}#{feedback}".white
        return true
      end
      puts "#{tabs}#{good} #{feedback}".light_red
      false
    end
  end
end
