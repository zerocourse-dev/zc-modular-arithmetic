# frozen_string_literal: true

require "spec_helper"

RSpec.describe ModularArithmetic do
  subject(:calc) { described_class.new }

  describe "#mod_exp" do
    it "computes 2^10 mod 1000" do
      expect(calc.mod_exp(2, 10, 1000)).to eq(24)
    end

    it "computes 3^13 mod 50" do
      expect(calc.mod_exp(3, 13, 50)).to eq(7)
    end

    it "handles exponent of 0" do
      expect(calc.mod_exp(5, 0, 3)).to eq(1)
    end

    it "handles base of 0" do
      expect(calc.mod_exp(0, 5, 3)).to eq(0)
    end

    it "handles mod of 1" do
      expect(calc.mod_exp(5, 3, 1)).to eq(0)
    end

    it "handles large numbers efficiently" do
      # 2^1000 mod 13 — must use square-and-multiply to not overflow
      expect(calc.mod_exp(2, 1000, 13)).to eq(3)
    end

    it "computes 7^256 mod 13" do
      expect(calc.mod_exp(7, 256, 13)).to eq(9)
    end
  end

  describe "#gcd" do
    it "computes gcd(48, 18)" do
      expect(calc.gcd(48, 18)).to eq(6)
    end

    it "computes gcd of coprime numbers" do
      expect(calc.gcd(17, 13)).to eq(1)
    end

    it "computes gcd when one divides the other" do
      expect(calc.gcd(12, 4)).to eq(4)
    end

    it "handles gcd(0, n)" do
      expect(calc.gcd(0, 5)).to eq(5)
    end

    it "handles gcd(n, 0)" do
      expect(calc.gcd(7, 0)).to eq(7)
    end

    it "is commutative" do
      expect(calc.gcd(48, 18)).to eq(calc.gcd(18, 48))
    end
  end

  describe "#extended_gcd" do
    it "returns correct Bezout coefficients for (35, 15)" do
      g, x, y = calc.extended_gcd(35, 15)
      expect(g).to eq(5)
      expect(35 * x + 15 * y).to eq(5)
    end

    it "returns correct Bezout coefficients for (240, 46)" do
      g, x, y = calc.extended_gcd(240, 46)
      expect(g).to eq(2)
      expect(240 * x + 46 * y).to eq(2)
    end

    it "handles coprime numbers" do
      g, x, y = calc.extended_gcd(7, 11)
      expect(g).to eq(1)
      expect(7 * x + 11 * y).to eq(1)
    end

    it "handles b = 0" do
      g, x, y = calc.extended_gcd(5, 0)
      expect(g).to eq(5)
      expect(5 * x + 0 * y).to eq(5)
    end
  end

  describe "#mod_inverse" do
    it "computes inverse of 3 mod 7" do
      expect(calc.mod_inverse(3, 7)).to eq(5)
    end

    it "verifies the inverse property" do
      inv = calc.mod_inverse(3, 7)
      expect((3 * inv) % 7).to eq(1)
    end

    it "computes inverse of 10 mod 17" do
      inv = calc.mod_inverse(10, 17)
      expect((10 * inv) % 17).to eq(1)
    end

    it "raises when no inverse exists" do
      expect { calc.mod_inverse(6, 9) }.to raise_error(ArgumentError)
    end

    it "raises when gcd != 1" do
      expect { calc.mod_inverse(4, 8) }.to raise_error(ArgumentError)
    end
  end

  describe "#euler_totient" do
    it "returns 1 for n=1" do
      expect(calc.euler_totient(1)).to eq(1)
    end

    it "returns p-1 for prime p" do
      expect(calc.euler_totient(7)).to eq(6)
      expect(calc.euler_totient(13)).to eq(12)
    end

    it "returns (p-1)(q-1) for product of two distinct primes" do
      # 15 = 3 * 5, phi(15) = 2 * 4 = 8
      expect(calc.euler_totient(15)).to eq(8)
    end

    it "computes phi(12) = 4" do
      expect(calc.euler_totient(12)).to eq(4)
    end

    it "computes phi for prime power" do
      # phi(8) = phi(2^3) = 8 * (1 - 1/2) = 4
      expect(calc.euler_totient(8)).to eq(4)
    end

    it "computes phi(1) through phi(10)" do
      expected = [1, 1, 2, 2, 4, 2, 6, 4, 6, 4]
      results = (1..10).map { |n| calc.euler_totient(n) }
      expect(results).to eq(expected)
    end
  end

  describe "#chinese_remainder" do
    it "solves the classic CRT example" do
      # x ≡ 2 (mod 3), x ≡ 3 (mod 5), x ≡ 2 (mod 7) => x = 23
      expect(calc.chinese_remainder([2, 3, 2], [3, 5, 7])).to eq(23)
    end

    it "solves a two-modulus system" do
      # x ≡ 1 (mod 3), x ≡ 2 (mod 5) => x = 7
      expect(calc.chinese_remainder([1, 2], [3, 5])).to eq(7)
    end

    it "returns correct result for single congruence" do
      expect(calc.chinese_remainder([3], [7])).to eq(3)
    end

    it "raises when moduli are not pairwise coprime" do
      expect { calc.chinese_remainder([1, 2], [4, 6]) }.to raise_error(ArgumentError)
    end
  end
end
