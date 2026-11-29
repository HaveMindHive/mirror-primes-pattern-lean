module
/-
Solution.lean (UNTRUSTED): the statements of Challenge.lean, verbatim, each proved by the
MirrorNumbersAll library (WallWalk.wall_walk, WallFormula.wall_formula, WallFormula.nth_prime_formula).
-/
public import Mathlib
public import MirrorNumbersAll.WallWalk
public import MirrorNumbersAll.WallFormula

@[expose] public section

theorem wall_walk (k f : ℤ) (hf : f = 1 ∨ f = -1) (n : ℕ) (hn : (n : ℤ) = 6 * k + f) (h5 : 5 ≤ n) :
    n.Prime ↔ ∀ r : ℕ, r.Prime → 5 ≤ r → r * r ≤ n →
      ∀ kr fr : ℤ, fr * fr = 1 → (r : ℤ) = 6 * kr + fr → ¬ (r : ℤ) ∣ k - f * fr * kr :=
  WallWalk.wall_walk k f hf n hn h5

theorem wall_formula (k f : ℤ) (hf : f = 1 ∨ f = -1) (n : ℕ) (hn : (n : ℤ) = 6 * k + f) (h5 : 5 ≤ n) :
    n.Prime ↔ ∀ j g : ℤ, 1 ≤ j → (g = 1 ∨ g = -1) → (6 * j + g) * (6 * j + g) ≤ n →
      ¬ (6 * j + g) ∣ k - f * g * j :=
  WallFormula.wall_formula k f hf n hn h5

theorem nth_prime_formula (n : ℕ) :
    Nat.nth Nat.Prime n + 1 =
      ((Finset.range (2 ^ (n + 1) + 1)).filter (fun a => Nat.count Nat.Prime a ≤ n)).card :=
  WallFormula.nth_prime_formula n

#print axioms wall_walk
#print axioms wall_formula
#print axioms nth_prime_formula
#print axioms WallWalk.wall_walk
#print axioms WallFormula.wall_formula
#print axioms WallFormula.nth_prime_formula
