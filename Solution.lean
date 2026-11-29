module
/-
Solution.lean (UNTRUSTED): the statements of Challenge.lean, verbatim, each proved by the MirrorNumbersAll
library (PrimeHandOff, WallWalk, WallWalkSix). The walk's definitions come from WallWalkSix.
-/
public import Mathlib
public import MirrorNumbersAll.PrimeHandOff
public import MirrorNumbersAll.WallWalk
public import MirrorNumbersAll.WallWalkSix

@[expose] public section

/-- THE WALL LAW: a prime block r = 6 kr + fr (r >= 5, fr = +-1) closes the seat 6k + f exactly when
k = f fr kr (mod r). -/
theorem wall_law (r : ℕ) (hr : r.Prime) (h5 : 5 ≤ r) (kr fr k f : ℤ) (hfr : fr * fr = 1)
    (hrr : (r : ℤ) = 6 * kr + fr) :
    (r : ℤ) ∣ 6 * k + f ↔ (r : ℤ) ∣ k - f * fr * kr :=
  PrimeHandOff.wall_law_prime r hr h5 kr fr k f hfr hrr

/-- THE WALL WALK: a seat n = 6k + f (f = +-1, n >= 5) is prime exactly when no prime block
r = 6 kr + fr (r >= 5, r * r <= n) has k = f fr kr (mod r). -/
theorem wall_walk (k f : ℤ) (hf : f = 1 ∨ f = -1) (n : ℕ) (hn : (n : ℤ) = 6 * k + f) (h5 : 5 ≤ n) :
    n.Prime ↔ ∀ r : ℕ, r.Prime → 5 ≤ r → r * r ≤ n →
      ∀ kr fr : ℤ, fr * fr = 1 → (r : ℤ) = 6 * kr + fr → ¬ (r : ℤ) ∣ k - f * fr * kr :=
  WallWalk.wall_walk k f hf n hn h5

/-- THE WALK NAMES THE PRIMES: run from 2 and 3 alone, laying each seat it names as a block, the wall
walk up to N names exactly the primes from 5 to N, in order. -/
theorem walk_names_the_primes (N : ℕ) :
    walk N = (List.range (N + 1)).filter (fun n => decide (5 ≤ n ∧ n.Prime)) :=
  WallWalkSix.walk_names_the_primes N

/-- THE COUNT: for N >= 3, the seats the walk names up to N, plus the mirrors 2 and 3, are every prime up to N. -/
theorem walk_count (N : ℕ) (hN : 3 ≤ N) : (walk N).length + 2 = Nat.primeCounting N :=
  WallWalkSix.walk_count N hN

#print axioms wall_law
#print axioms wall_walk
#print axioms walk_names_the_primes
#print axioms walk_count
