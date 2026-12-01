#!/usr/bin/env ruby

require "test/unit"
require_relative "../../../lib/learn-japanese/game/sound"

class SoundGameTest < Test::Unit::TestCase
  def test_sounds_to_hiragana
    game = Game::Sound.new

    values = [
      [%w[a], "あ"],
      [%w[a i], "あい"],
      [%w[a ka], "あか"]
    ]
    values.each do |data|
      hiragana = game.to_hiragana(data[0])[:hiragana]
      assert_equal data[1], hiragana
    end
  end
end
