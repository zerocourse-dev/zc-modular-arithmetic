# Modular Arithmetic Calculator

A ZeroCourse project for Course 1.1: Discrete Mathematics (Week 3).

## What You'll Build

Implement a `ModularArithmetic` class with these methods:

| Method | Description |
|--------|-------------|
| `mod_exp(base, exp, mod)` | Fast modular exponentiation (square-and-multiply) |
| `gcd(a, b)` | Euclidean algorithm for Greatest Common Divisor |
| `extended_gcd(a, b)` | Extended Euclidean — returns [gcd, x, y] |
| `mod_inverse(a, mod)` | Modular multiplicative inverse via extended GCD |
| `euler_totient(n)` | Euler's totient function |
| `chinese_remainder(remainders, moduli)` | Chinese Remainder Theorem solver |

## Getting Started

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Run the tests (they will all fail initially):
   ```bash
   bundle exec rspec
   ```

3. Open `lib/modular_arithmetic.rb` and implement each method.

4. Run the tests again to check your progress.

## Tips

- Start with `gcd` — it's the simplest and everything else builds on it.
- `extended_gcd` extends `gcd` to also find Bezout coefficients.
- `mod_inverse` uses `extended_gcd` to find the inverse.
- `mod_exp` should use the square-and-multiply algorithm for O(log n) performance.
- `chinese_remainder` combines `mod_inverse` with the CRT formula.

## Running Tests

```bash
bundle exec rspec                    # Run all tests
bundle exec rspec --format doc       # Verbose output
bundle exec rspec spec/ -e "gcd"     # Run only gcd tests
```
