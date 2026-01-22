require "minitest/autorun"
require_relative "../src/adder"

class AdderTest < Minitest::Test
  def test_half_adder
    assert_equal([0, 0], Adder.half_adder(0, 0))
    assert_equal([1, 0], Adder.half_adder(0, 1))
    assert_equal([1, 0], Adder.half_adder(1, 0))
    assert_equal([0, 1], Adder.half_adder(1, 1))
    assert_raises(ArgumentError) { Adder.half_adder(2, 0) }
  end

  def test_full_adder
    assert_equal([0, 0], Adder.full_adder(0, 0, 0))
    assert_equal([1, 0], Adder.full_adder(0, 0, 1))
    assert_equal([1, 0], Adder.full_adder(0, 1, 0))
    assert_equal([0, 1], Adder.full_adder(0, 1, 1))
    assert_equal([1, 0], Adder.full_adder(1, 0, 0))
    assert_equal([0, 1], Adder.full_adder(1, 0, 1))
    assert_equal([0, 1], Adder.full_adder(1, 1, 0))
    assert_equal([1, 1], Adder.full_adder(1, 1, 1))
    assert_raises(ArgumentError) { Adder.full_adder(2, 0, 0) }
  end

  def test_constrain_condition
    assert_raises(NoMethodError) { Adder.constrain_condition(0, 1) }
  end
end
