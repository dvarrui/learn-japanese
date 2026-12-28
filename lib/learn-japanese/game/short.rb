require_relative "../chars/hiragana"

module Game
  class ShortAnswer
    def initialize(max = 10)
      @hiragana = Chars::Hiragana.new

      @score = 0
      @max_score = max
    end

    def run
      puts "Write Romaji symbol:"

      keys = @hiragana.data.keys
      while @score < @max_score
        keys.shuffle!
        guess_japanise_symbol(keys[0])
      end
    end

    private

    def guess_japanise_symbol(key)
      japanise = @hiragana.data[key]
      progress = "[ #{@score}/#{@max_score} ]"
      print "#{progress.white} #{japanise.light_yellow} ? "

      resp = $stdin.gets.chomp
      exit if resp.empty?
      if resp == key.to_s
        @score += 1
        return true
      end
      puts "The answer is #{key}".light_red
      false
    end
  end
end
