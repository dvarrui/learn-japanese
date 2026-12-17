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
      puts "Choose the right position:"
      keys = @hiragana.data.keys.clone

      while @score < @max_score
        keys.shuffle!
        guess_japanise_symbol(keys)
      end
    end

    private

    def guess_japanise_symbol(keys)
      good = keys[0].clone
      mistakes = @hiragana.mistakes[good].split(",").shuffle
      options = ([good] + mistakes + keys).uniq[0, 4]
      if options.size != 4
        raise "TOFIX: 4 options are required"
      end
      options.shuffle!

      hiraganas = options.map do
        symbol = @hiragana.data[it]
        if symbol.nil?
          warn "[WARN] Unkown symbol for <#{it}>!"
        end
        symbol
      end
      progress = "[ #{@score}/#{@max_score} ]"
      print "#{progress.white} #{hiraganas.join(", ")} #{good.to_s.light_yellow}? (1,2,3,4) "

      index = $stdin.gets.to_i
      exit if index.zero?
      if good == options[(index - 1)]
        @score += 1
        return true
      end
      puts "The answer is #{@hiragana.data[good]}".light_red
      false
    end
  end
end
