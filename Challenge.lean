module
/-
Challenge.lean (TRUSTED, Mathlib-only): the three headline statements of the mirror-numbers library,
each with proof `sorry`. Solution.lean proves them from MirrorNumbersAll; comparator checks
statement equality, axioms (propext, Quot.sound, Classical.choice) and replays both kernels.
-/
public import Mathlib

public section

/-- The wall walk: a seat n = 6k + f (f = +-1, n >= 5) is prime exactly when no prime block
r = 6 kr + fr (r >= 5, r * r <= n) has k = f fr kr (mod r). -/
theorem wall_walk (k f : ℤ) (hf : f = 1 ∨ f = -1) (n : ℕ) (hn : (n : ℤ) = 6 * k + f) (h5 : 5 ≤ n) :
    n.Prime ↔ ∀ r : ℕ, r.Prime → 5 ≤ r → r * r ≤ n →
      ∀ kr fr : ℤ, fr * fr = 1 → (r : ℤ) = 6 * kr + fr → ¬ (r : ℤ) ∣ k - f * fr * kr := by
  sorry

/-- One formula for the primes, in wall coordinates: a seat n = 6k + f (f = +-1, n >= 5) is prime
exactly when no block 6j + g (j >= 1, g = +-1) with (6j + g)^2 <= n divides k - f g j. -/
theorem wall_formula (k f : ℤ) (hf : f = 1 ∨ f = -1) (n : ℕ) (hn : (n : ℤ) = 6 * k + f) (h5 : 5 ≤ n) :
    n.Prime ↔ ∀ j g : ℤ, 1 ≤ j → (g = 1 ∨ g = -1) → (6 * j + g) * (6 * j + g) ≤ n →
      ¬ (6 * j + g) ∣ k - f * g * j := by
  sorry

/-- One formula for the n-th prime (p_0 = 2): p_n + 1 = #{a <= 2^(n+1) : at most n primes below a}. -/
theorem nth_prime_formula (n : ℕ) :
    Nat.nth Nat.Prime n + 1 =
      ((Finset.range (2 ^ (n + 1) + 1)).filter (fun a => Nat.count Nat.Prime a ≤ n)).card := by
  sorry
