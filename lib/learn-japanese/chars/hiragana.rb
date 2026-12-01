require "yaml"
require "colorize"
require_relative "../show"

module Chars
  class Hiragana
    # Silabario japonés
    attr_reader :chars, :miskakes

    def initialize
      filename = File.join(File.dirname(__FILE__), "hiragana", "chars.yaml")
      @chars = YAML.load_file(filename)

      filename = File.join(File.dirname(__FILE__), "hiragana", "mistakes.yaml")
      @mistakes = YAML.load_file(filename)
    end

    def symbols
      @chars.keys
    end

    def sounds_to_hiragana(sounds)
      hiragana_array = sounds.map { @chars[_1] || "*" }
      hiragana_array.join("")
    end

    def hiraganas_to_sound(hiraganas_input)
      sounds_array = hiraganas_input.map do |hiragana_input|
        sound = "*"
        @chars.each_pair do |key, value|
          sound = key if value == hiragana_input
        end
        sound
      end

      sounds_array.join("")
    end

    def show
      Show.table(@chars)

      show_mistakes
    end

    def show_mistakes
      @mistakes.each_pair do |key, value|
        print "#{key} #{@chars[key]} ".rjust(10)
        value.split(",").each { |v| print "| #{v} #{@chars[v]} " }
        puts ""
      end
    end
  end
end
