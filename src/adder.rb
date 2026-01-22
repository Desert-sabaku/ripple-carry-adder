# A simple module implementing half adder and full adder logic
# DON'T `include` / `extend` this module directly; use module functions instead.
module Adder
  # Performs half addition on two binary digits
  #
  # @param first [Integer] The first binary digit (0 or 1)
  # @param second [Integer] The second binary digit (0 or 1)
  # @return [Array<Integer>] An array containing the sum and carry
  def half_adder(first, second)
    constrain_condition(first, second)

    [first ^ second, first & second]
  end

  # Performs full addition on three binary digits
  #
  # @param first [Integer] The first binary digit (0 or 1)
  # @param second [Integer] The second binary digit (0 or 1)
  # @param third [Integer] The third binary digit (0 or 1)
  # @return [Array<Integer>] An array containing the sum and carry
  def full_adder(first, second, third)
    constrain_condition(first, second, third)

    sum1, carry1 = half_adder(first, second)
    sum2, carry2 = half_adder(sum1, third)
    final_carry = carry1 | carry2
    [sum2, final_carry]
  end

  module_function :half_adder, :full_adder

  private

  # Constrain the input value to be either 0 or 1
  #
  # @param value [*integer] The input value to constrain
  def constrain_condition(*values)
    values.each do |value|
      raise ArgumentError, "Inputs must be 0 or 1" unless valid_binary?(value)
    end
  end

  # Check if the value is a valid binary digit
  #
  # @param value [Integer] The input value to check
  # @return [Boolean] True if the value is 0 or 1, false otherwise
  def valid_binary?(value)
    [0, 1].include?(value)
  end
end
