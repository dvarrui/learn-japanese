#!/usr/bin/env ruby

require "test/unit"
require_relative "../../../lib/learn-japanese/game/sound"

class SoundGameTest < Test::Unit::TestCase
  def test_sounds_to_hiragana
    game = Game::Sound.new

    values = [
      [%w[a], "a", "あ", "?"],
      [%w[a i], "ai", "あい", "amor"],
      [%w[a ka], "aka", "あか", "rojo"]
    ]
    values.each do |value|
      data = game.to_hiragana(value[0])
      assert_equal value[1], data[:sounds]
      assert_equal value[2], data[:hiragana]
      assert_equal value[3], data[:spanish]
    end
  end
end
