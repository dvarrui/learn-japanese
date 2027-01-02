require "yaml"
# require "colorize"
require_relative "../show"

module Lang
  class Hiragana
    # Silabario japonés
    attr_reader :data, :mistakes

    def initialize
      filename = File.join(File.dirname(__FILE__), "files", "hiragana.yaml")
      @data = YAML.load_file(filename)

      filename = File.join(File.dirname(__FILE__), "files", "mistakes.yaml")
      @mistakes = YAML.load_file(filename)
    end

    def symbols
      @data.keys
    end

    def romaji_to_japanese(sounds)
      japanese_array = sounds.map { @data[it] || "*" }
      japanese_array.join("")
    end

    def japanese_to_romaji(input)
      sounds_array = input.map do |item|
        sound = "*"
        @data.each_pair do |key, value|
          sound = key if value == item
        end
        sound
      end

      sounds_array.join("")
    end

    def show
      Show.table(@data)
    end

    def show_mistakes
      @mistakes.each_pair do |key, value|
        print "#{key} #{@data[key]} ".rjust(10)
        value.split(",").each { |v| print "| #{v} #{@data[v]} " }
        puts ""
      end
    end
  end
end
