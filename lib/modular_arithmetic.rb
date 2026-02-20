# frozen_string_literal: true

# Modular Arithmetic Calculator
#
# Implement the methods below. Each method has a description of what it should do.
# Run `bundle exec rspec` to check your solutions.
#
# Hint: Start with gcd, then extended_gcd, then mod_inverse — each builds on the previous.

class ModularArithmetic
  # Compute (base^exp) % mod using fast modular exponentiation (square-and-multiply).
  # This should be O(log exp), NOT O(exp).
  #
  # Examples:
  #   mod_exp(2, 10, 1000)  => 24    (2^10 = 1024, 1024 % 1000 = 24)
  #   mod_exp(3, 13, 50)    => 7
  #
  # @param base [Integer] the base (non-negative)
  # @param exp [Integer] the exponent (non-negative)
  # @param mod [Integer] the modulus (positive)
  # @return [Integer] (base^exp) % mod
  def mod_exp(base, exp, mod)
    raise NotImplementedError, "Implement mod_exp"
  end

  # Compute the Greatest Common Divisor using the Euclidean algorithm.
  #
  # Examples:
  #   gcd(48, 18) => 6
  #   gcd(17, 13) => 1  (coprime)
  #
  # @param a [Integer] first number (non-negative)
  # @param b [Integer] second number (non-negative)
  # @return [Integer] the GCD of a and b
  def gcd(a, b)
    raise NotImplementedError, "Implement gcd"
  end

  # Extended Euclidean Algorithm.
  # Returns [gcd, x, y] such that a*x + b*y = gcd(a, b).
  # This is the foundation for computing modular inverses.
  #
  # Examples:
  #   extended_gcd(35, 15) => [5, 1, -2]   (35*1 + 15*(-2) = 5)
  #
  # @param a [Integer]
  # @param b [Integer]
  # @return [Array<Integer>] [gcd, x, y] where a*x + b*y = gcd
  def extended_gcd(a, b)
    raise NotImplementedError, "Implement extended_gcd"
  end

  # Compute the modular multiplicative inverse of a modulo mod.
  # Returns x such that (a * x) % mod == 1.
  # Raises ArgumentError if no inverse exists (when gcd(a, mod) != 1).
  #
  # Examples:
  #   mod_inverse(3, 7)  => 5    (3 * 5 = 15, 15 % 7 = 1)
  #   mod_inverse(6, 9)  => raises ArgumentError (gcd(6,9) = 3, not coprime)
  #
  # @param a [Integer]
  # @param mod [Integer] the modulus (positive)
  # @return [Integer] the modular inverse
  # @raise [ArgumentError] if a and mod are not coprime
  def mod_inverse(a, mod)
    raise NotImplementedError, "Implement mod_inverse"
  end

  # Euler's totient function phi(n).
  # Returns the count of integers from 1 to n that are coprime with n.
  #
  # Examples:
  #   euler_totient(1)   => 1
  #   euler_totient(7)   => 6   (7 is prime, so phi(7) = 6)
  #   euler_totient(12)  => 4   (1, 5, 7, 11 are coprime with 12)
  #
  # @param n [Integer] positive integer
  # @return [Integer] phi(n)
  def euler_totient(n)
    raise NotImplementedError, "Implement euler_totient"
  end

  # Chinese Remainder Theorem solver.
  # Given remainders [r1, r2, ...] and moduli [m1, m2, ...],
  # find the smallest non-negative x such that:
  #   x ≡ r1 (mod m1)
  #   x ≡ r2 (mod m2)
  #   ...
  #
  # Raises ArgumentError if moduli are not pairwise coprime.
  #
  # Examples:
  #   chinese_remainder([2, 3, 2], [3, 5, 7]) => 23
  #   (23 % 3 = 2, 23 % 5 = 3, 23 % 7 = 2)
  #
  # @param remainders [Array<Integer>]
  # @param moduli [Array<Integer>]
  # @return [Integer] the solution x
  # @raise [ArgumentError] if moduli are not pairwise coprime
  def chinese_remainder(remainders, moduli)
    raise NotImplementedError, "Implement chinese_remainder"
  end
end
