require "csv"
#require "yaml"

module Chars
  module Dictionary
    def self.words_from_yaml
      filename = File.join(File.dirname(__FILE__), "words.yaml")
      YAML.load_file(filename)
    end

    def self.words
      filename = File.join(File.dirname(__FILE__), "words.csv")
      items = CSV.read(filename, headers: true, header_converters: :symbol).map do |row|
        h = {}
        row.each_pair { |key, value| h[key] = value&.strip }
        h[:tags] = h[:tags] ? h[:tags].split(',').map(&:strip) : []
        h
      end
    end
  end
end
