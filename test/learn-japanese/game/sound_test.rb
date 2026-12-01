#!/usr/bin/env ruby

require "test/unit"
require_relative "../../../lib/learn-japanese/game/sound"

class SoundGameTest < Test::Unit::TestCase
  def test_new
    game = Game::Sound.new
    sounds = %w[a]
    hiragana = game.to_hiragana(sounds)[:hiragana]

    assert_equal "あ", hiragana
  end
end
