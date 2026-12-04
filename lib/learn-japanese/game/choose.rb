#!/usr/bin/env ruby

require_relative "../chars/hiragana"

module Game
  class ChooseAnswer
    def initialize(max = 10)
      @hiragana = Chars::Hiragana.new
      @score = 0
      @max_score = max
    end

    def run
      puts "Choose the right answer:"

      while @score < @max_score
        guess_japanise_symbol(@hiragana.chars.keys.clone)
      end
    end

    private

    def guess_japanise_symbol(keys)
      keys.shuffle!
      good = keys[0].clone
      mistakes = @hiragana.mistakes[good].split(",").shuffle
      options = ([good] + mistakes + keys).uniq[0, 4]
      options.shuffle!

      japanises = options.map { @hiragana.chars[_1] }
      progress = "[ #{@score}/#{@max_score} ]"
      print "#{progress.white} #{japanises.join(", ")} #{good.to_s.light_yellow}? (1,2,3,4) "

      index = $stdin.gets.to_i
      exit if index.zero?
      if good == options[(index - 1)]
        @score += 1
        return true
      end
      puts "The answer is #{@hiragana.chars[good]}".light_red
      false
    end
  end
end
