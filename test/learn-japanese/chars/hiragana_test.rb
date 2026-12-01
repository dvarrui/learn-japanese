#!/usr/bin/env ruby

require "test/unit"
require_relative "../../../lib/learn-japanese/chars/hiragana"

class HiraganaTest < Test::Unit::TestCase
  def test_new
    h = Chars::Hiragana.new
    list = h.chars

    assert_equal 107, list.size
  end
end
