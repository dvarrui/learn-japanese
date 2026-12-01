require_relative "../chars/hiragana"

module Game
  class ShortAnswer
    def initialize(max = 10)
      @hiragana = Chars::Hiragana.new

      @score = 1
      @max_score = max
    end

    def run
      keys = @hiragana.chars.keys
      while @score < @max_score
        keys.shuffle!
        guess_japanise_symbol(keys[0])
      end
    end

    private

    def guess_japanise_symbol(key)
      japanise = @hiragana.chars[key]
      progress = "[ #{@score}/#{@max_score} ]"
      print "#{progress.white} #{japanise.light_yellow} ? "

      resp = $stdin.gets.chomp
      exit if resp.empty?
      if resp == key.to_s
        @score += 1
        return true
      end
      puts "La respuesta es #{key}".light_red
      false
    end
  end
end
