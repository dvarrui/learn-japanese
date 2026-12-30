#!/usr/bin/env ruby

require "test/unit"
require_relative "../../../lib/learn-japanese/data/hiragana"

class HiraganaTest < Test::Unit::TestCase
  def test_new
    h = Data::Hiragana.new
    list = h.data

    assert_equal 107, list.size
  end
end
