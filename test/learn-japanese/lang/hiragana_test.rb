#!/usr/bin/env ruby

require "test/unit"
require_relative "../../../lib/learn-japanese/lang/hiragana"

class HiraganaTest < Test::Unit::TestCase
  def test_new
    h = Lang::Hiragana.new
    list = h.data

    assert_equal 107, list.size
  end
end
